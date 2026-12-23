# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Counts of distinct partitions with prime sum plus product through one hundred seventy

## Original statement

    Let $n$ be a positive integer. For each unordered partition of $n$ into distinct positive integers, let $P$ be the product of its parts. Write $a(n)$ for the number of such partitions with $n+P$ prime.
    
    For $1\le n\le170$, the count is positive exactly when $n\ne 2$. For odd $n$ from $3$ through $169$, the strict inequality $a(n)>\max(a(n-1),a(n+1))$ fails exactly at $3,5,105,165$. The triples centered at $79$ and $105$ are $(29,19204,100)$ and $(644,650,1030)$ respectively.
    
    The counts for inputs one through one hundred seventy in order, ten per row, are
    
    $(1,0,1,1,1,1,3,1,3,2)$
    
    $(4,2,6,2,5,3,15,1,26,1)$
    
    $(10,6,44,3,27,6,24,7,113,4)$
    
    $(138,9,29,14,73,5,273,12,57,13)$
    
    $(483,8,588,19,53,31,920,9,651,17)$
    
    $(170,38,1714,16,581,37,279,63,3146,10)$
    
    $(3765,88,228,89,1371,12,6693,108,699,34)$
    
    $(9767,32,11616,184,341,180,4808,29,19204,100)$
    
    $(1666,304,27507,32,6650,371,2424,242,46022,24)$
    
    $(15527,448,3542,564,14105,98,88500,317,3191,222)$
    
    $(120829,73,141793,644,650,1030,192857,136,225442,216)$
    
    $(11051,556,303007,121,56210,1495,9892,1922,120839,73)$
    
    $(312547,2330,21756,2261,127224,114,837031,3215,31151,484)$
    
    $(1105467,188,306422,4150,7909,3183,1692920,267,1937693,469)$
    
    $(58907,5784,783177,470,379643,7288,24520,7060,3761925,172)$
    
    $(4298958,6702,76715,1736,668844,448,6351767,11956,154357,2611)$
    
    $(1741779,848,9349887,14131,13907,17357,12053650,417,7747490,2347)$
    
    For $n=1$ the only partition is $1$, giving the prime $2$ and $a(1)=1$. For $n=2$ the only partition is $2$, giving the composite $4$ and $a(2)=0$.
    
    For $7$ the complete list is $7,6+1,5+2,4+3,4+2+1$. The corresponding values of $n+P$ are $14,13,17,19,15$. The primes are $13,17,19$, so $a(7)=3$.
    
    For $10$ the complete list is $10,9+1,8+2,7+3,6+4,7+2+1,6+3+1,5+4+1,5+3+2,4+3+2+1$. The corresponding values of $n+P$ are $20,19,26,31,34,24,28,30,40,34$. The primes are $19,31$, so $a(10)=2$.

## Source or original work

    Akash Suresh defined the sequence and supplied the examples. Sean A. Irvine extended the reported range to one hundred seventy in revision five. Revision eight credits the current table to Suresh and records the corrected finite comparison.

## Definitions and assumptions

    All inputs are positive integers. Order is ignored. Every part is positive and used once in a distinct partition.
