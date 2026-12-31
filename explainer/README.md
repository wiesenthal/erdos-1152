# Can you fix one more point?

The blue and yellow curves agree at all three white dots. Try to close the gap on the right. What happens on the left?

[![Watch on YouTube. The yellow polynomial moves through the three white dots. Closing either gap makes the other twice as large.](images/two-gaps.gif)](https://www.youtube.com/watch?v=ZlcXtYQg2kQ)

- [Watch on YouTube (7:55)](https://www.youtube.com/watch?v=ZlcXtYQg2kQ)
- [Watch with the three interactive experiments](https://wiesenthal.github.io/erdos-1152/)
- [Download the film (MP4)](https://raw.githubusercontent.com/wiesenthal/erdos-1152/main/explainer/erdos-1152.mp4)
- [English captions](erdos-1152.en.srt)
- [Download the interactive guide (ZIP)](https://raw.githubusercontent.com/wiesenthal/erdos-1152/main/explainer/erdos-1152-interactive.zip)

Unzip the download and open `interactive.html` in a browser to move the curves, test the grid and hide a peak between samples. It works offline. The [HTML source](interactive.html) is also available. The film also includes captions and chapter markers.

## One extra point is easy

The blue curve is x⁴. The yellow curve starts as x². At x = ½ the blue height is 1/16 and the yellow height is ¼. The same goes for −½.

Matching the samples exactly is called **interpolation**. We can change the yellow curve while keeping all three samples fixed. Add any multiple of

**(x + 1) x (x − 1).**

At each white dot one of those factors is zero. Everywhere else the product is nonzero, so we can pick a multiplier to hit any one more point. At a multiplier of ½, the right gap disappears and the left gap doubles.

This works for a million samples too. Multiply together one factor per sample. Adding a multiple of that product costs just one extra degree, where degree means the highest power of x.

## What happens as the number of samples grows?

The blue curve above is easy to recover. As soon as degree four is allowed, the yellow curve can simply copy x⁴. [Erdős problem 1152](https://www.erdosproblems.com/1152) asks about a harder case.

1. **Choose all the sample positions and degree limits.** Row one has one sample, row two has two, and so on. In each row, the positions are distinct and lie between −1 and 1.
2. **Draw one continuous curve.** The same curve supplies every sample in every row.
3. **Fit each row.** The fitter sees the entire curve and can choose any polynomial within the limit that matches that row’s samples.

With n samples, degree n − 1 always suffices. Allow some extra coefficients. Their number can grow without bound, as long as their fraction of n tends to zero. For instance, 10 extras for 100 samples is 10%, while 1,000 extras for a million is 0.1%.

Here is the surprise. **For any such sampling plan and degree limits, there is one continuous curve, bounded between −1 and 1, that defeats every allowed sequence of fits.** At almost every position, the fitted heights become arbitrarily large in absolute value, arbitrarily late in the sequence.

![The example sequence 0, 2, 0, 4, 0, 6 and so on returns to zero but has no finite upper bound.](images/jumps.png)

“Almost every” allows exceptions of total length zero. Pick a point first and a fitter can protect it forever. Fix the fits first and the set of points that stay bounded has total length zero. **Different fits can protect different points.**

## How can one argument cover every possible fit?

Back in the three-dot example, plot the yellow heights at −½ and ½ as the coordinates of a single dot. Call them a and b. Turning the dial adds as much to one as it takes from the other. Their sum is always ½.

![The yellow line a + b = ½ misses the square where each coordinate is between −⅛ and ⅛.](images/square.png)

The blue target is inside the green square. Even the largest sum in that square is only ¼. All the possible replies miss it. We know this without trying a single setting.

Now imagine 17 possible starting heights in each direction. From any starting pair the fitter can slide along its own diagonal. The best move brings both heights to their average, so a pair can reach the square exactly when **|a + b| ≤ ¼**.

![Five diagonals of the 17 by 17 grid can reach the square, containing 79 of 289 starting pairs.](images/count.png)

With a grid step of ⅛, five diagonals qualify. They hold 15 + 16 + 17 + 16 + 15 = 79 dots. Spread the dots four times farther apart and only the 17 on the middle diagonal remain. Counting starting pairs lets us handle a different reply for every pair.

## Where does the spread come from?

A tiny change at the samples can produce an enormous change between them. For a concrete example, put 30 samples outside the middle gap, all at distances of at least 0.62 from zero. The polynomial 16(1 − x²)¹⁴ reaches 16 at the center. Its largest sampled value is less than 0.018.

![A degree 28 peak reaches 16 between 30 samples whose values round to at most 0.0180.](images/peak.png)

The proof needs many such effects at once. Where samples are crowded, it chooses the signs of small changes so their effects reinforce each other. A determinant measures how much independent variation remains after the fitter uses the extra coefficients. At a fixed stage the number of available test intervals grows at least in proportion to n. The number of extra coefficients grows more slowly.

The two-height picture is a model for this argument. [Sections 2–7 of the preprint](../Proof.pdf#page=3) give the estimates for arbitrary sample positions.

## How does a finite count say anything about length?

Suppose every choice of sample data had a fit that stayed small on too much of the test region. Pick one such fit per choice. In each test interval, find the point where the largest number of those fits are small. This count is at least the average across the interval. Adding the counts would beat the grid bound.

So some choice of data defeats every reply on most of the test region. While enough length remains where earlier fits stayed small, a new row removes a minimum amount. A finite block of rows then suffices, even if different fits lose different pieces.

![Successive continuous corrections preserve the earlier white dots and shrink in size.](images/limit.png)

Keep old sample values fixed. Connect the new changes continuously and limit them to ½, then ¼, then ⅛, and so on. These budgets add to one. The sum of the corrections converges uniformly to give a single continuous curve.

Now fix any sequence of fits. For the first block, mark where every fit in that block stayed within ±1. For the second, use ±2. Keep raising the limit. The proof makes the total marked lengths smaller than ½, ¼, ⅛, and so on.

![Later blocks have smaller marked sets. The sum of the remaining length bounds tends to zero.](images/tail.png)

Even the sum of all marked lengths from the third block onward is at most ¼. Start later and this bound shrinks to zero. So the set of points marked infinitely often has length zero. Everywhere else, every sufficiently late block contains a fit that breaks its own height limit.

That is how a fitter can keep any chosen point exact forever while losing almost every point.

## Follow the proof

The [preprint, §§1 and 8](../Proof.pdf#page=2) gives the degree condition, the order of choices and the passage to a continuous curve. The Lean file contains the [unboundedness argument](../Solution.lean#L859-L899) and the [final nonconvergence theorem](../Solution.lean#L4476-L4486). See the [repository notes](../README.md#attribution-and-review) for attribution and review status.

This guide explains Miles Wiesenthal’s AI-assisted preprint and Lean proof. The guide and film were created with AI, including synthetic narration.
