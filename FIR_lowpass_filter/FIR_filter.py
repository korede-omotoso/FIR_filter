import numpy as np
import matplotlib.pyplot as plt

#converts 2's complimwnt bin to dec
def todecimal( x, bits):
    x = x.strip() 
    assert len(x) <= bits #note <= i less than or equal to.
    n = int(x, 2) #converts int x to base 2 value
    s = 1 << (bits- 1) 
    return ( n & s - 1 ) - (n & s)


#number of taps 
tap = 8
#for computing first scale, we set the coeffient to be 1/nth the other of the filter + 1
N1 = 8
#this is used conert the input to 16 bit value
N2 = 16
# we are storing the utput in an 32 bit width
N3 = 32

real_coef = float(1)/tap
bit_coef = np.binary_repr(int(real_coef*(2**(N1-1))), N1)

#creating an anolog signal using sin and cosine wave and adding noise with some rand values
timeVector = np.linspace(0, 2*np.pi, 100)
output = np.sin(2*timeVector) + np.cos(3*timeVector) + 0.3*np.random.randn(len(timeVector))

plt.plot(output)
plt.show()

#appending all the value from out put into a list to see the value in int form
list1 = []
for number in output:
    list1.append(np.binary_repr(int(number*(2**(N1-1))), N2))
    
#print(list1)

#save file
with open("input.data", 'w') as file:
    for number in list1:
        file.write(number + '\n')
        
read_b = []
#read data
with open("save_1.data") as file:
    for line in file:
        read_b.append(line.rstrip('\n'))
                      
#we have to convert the values back to decimal

n_l = []
for by in read_b:
    n_l.append(todecimal(by, N3)/(2**(2*(N1-1))))
    
plt.plot(output, color='blue', linewidth=3, label='Original signal')
plt.plot(n_l, color='red', linewidth=3, label='Filtered signal')
plt.legend()
plt.savefig('results.png', dpi=600)
plt.show()



