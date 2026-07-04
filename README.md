## Binary Coded Decimal to 7 Segment Display

I cheated and used a decimal, but really doesn't change much. I was going to 
test this by physically making bitstreams for each hex digit from 0 to F but I 
thought, why not just read a button and increment my logic. That way I can test that 
my pseudo 4:6 gearbox was working correctly! 

This was where the scope creep came in, first off it's rather uncouth to not clock inputs. 
You never know what you would get and where you will end up.

So I added a clk and used the clock to get inputs, but buttons are finicky! Again you never
know what you have is it pressed or not? Was it let go or not? Then I remembered more than once
I have worked on debouncing buttons and pulled in such a module from another project and Voila 
I could count! 

Very primitive but for it's purposes it works!
