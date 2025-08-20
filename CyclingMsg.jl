# example from https://enccs.github.io/julia-for-hpc/MPI/
using MPI
MPI.Init()

comm = MPI.COMM_WORLD
rank = MPI.Comm_rank(comm)
size = MPI.Comm_size(comm)

# where to send to
dst = mod(rank+1, size)
# where to receive from
src = mod(rank-1, size)

# unititalised send and receive buffers
send_mesg = Array{Float64}(undef, 5)
recv_mesg = Array{Float64}(undef, 5)

# fill the send array
fill!(send_mesg, Float64(rank))

print("$rank: Sending   $rank -> $dst = $send_mesg\n")
MPI.Send(send_mesg, comm, dest=dst, tag=rank+32)

MPI.Recv!(recv_mesg, comm, source=src,  tag=src+32)
print("$rank: Received $src -> $rank = $recv_mesg\n")

MPI.Barrier(comm)
