# example from https://enccs.github.io/julia-for-hpc/MPI/
using MPI
MPI.Init()

comm = MPI.COMM_WORLD
rank = MPI.Comm_rank(comm)
size = MPI.Comm_size(comm)

include("./estimate_pi.jl")

t1 = time()
num_points = 10^9

# divide work evenly between ranks
my_points = floor(Int, num_points / size)
remainder = num_points % size
if rank < remainder
    my_points += 1
end

# each rank computes pi for their points
pi = estimate_pi(my_points)

# sum up all estimates and average on root tank
pi_sum = MPI.Reduce(pi, +, comm, root=0)    

if rank == 0
    println("pi = $(pi_sum / size)")
end
t2 = time()
println("elapsed time = $(t2 - t1)")
