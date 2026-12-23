# Day 1 notes

1. D flip flop is a sequential circuit which copies the value of din into q and saves it until the next rising edge. There are two more things which affect the output (q): reset, if reset is 1 then all the value goes to 0, and en, which decides if din will be copied to q or not.

2. We use `<=` because in clocked blocks we have to assign all the values on the rising edge at once. The non blocking `<=` statement checks all the values at the right hand side and then assigns them to the left hand side at the same time.

3. Reset always wins. It gives the value 0, and we need it because without reset we will have the value x, which is neither 0 nor 1 and it confuses the system. Enable decides whether to pass the value or not.

4. A register is a block that holds the value which is given to it. It is made of d flip flops, one for each bit. For a counter we add an extra conditional block with an incrementing statement at every rising edge of the clock.

5. wire carries the value and reg holds it.

6. I will not mix up wire and reg. Also I will avoid the initial begin mistake: if there is a single statement we don't need begin and end.
