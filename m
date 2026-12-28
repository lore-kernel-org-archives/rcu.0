Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478100;
	b=JT77S9lmAOZUyTq0gD4cCoWlJG/8C7iETEqAZejEIjfrfvVwesob5VPpNH49s/yEUJq9
	 /50p9vVIR4elgci/6xA2dLkqp91a2hhr2fbXc1DV9n3AZxllao6m4hPRY8CU3lA9lKRc5
	 UUZcf2YdQ35DolGkKkvh8uEGH5HGhGrI+ToKWaOyknktR5E4POYOHO6vNZPwkHUi1kYtu
	 PlRbW0y3ekpqP47ASDTS9G4qssanqcWH8wzn7gB4IYoCShstV5ZSaVySj+QTcnEbuTpSI
	 xjtP4RVgUCGDAti5cZVz7QXic09yHIZfDHPhMzJgYpfZCia9UQ5nK4d/DPIXX3GIGPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478100;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=jFaFFgadC1y9a52PV9Gnqc7uMDR6KEL/medHJr3wmy0=;
	b=fkabKdRLhk8DLdcwgtabwgpBB3PZuZuaa/BOCySM3GeQicOxC3v8CdJbyF9oiI8wl9eJ
	 PyZv3eGsUuCSLSxuHIZMdwQErhP8uOyAABhZH6zliB3n3AnOFAOliJ/B7QxvVkVCN1a4K
	 Lu59livi4Sd1eEhhAmmsTPL7PTX1l0CgSBE/09jssn0ONnUibHxlOnAU7XapTvGKCCzAt
	 dQAvPNX3lM2aCx0KfXwlEnjdyXzxJrVUHl69a1mo4NroMZCSxSiDESnk4XkMcTIGtoW+v
	 9XHC6+k5BsK9TeQXuEb7MwZi5R6dOxS3CRHd38M421QvckUZS2jL4S/unfy0gBoI3Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/78Ctuc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C16E606A31F;
	Mon, 28 Dec 2026 17:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/78Ctuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 403691F000D9;
	Mon, 28 Dec 2026 17:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478100;
	bh=jFaFFgadC1y9a52PV9Gnqc7uMDR6KEL/medHJr3wmy0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=N/78CtucFOFDo71V3D3nMKfeN1flSQ1V7R6zSuX0YMAtW7fuvlih74N8tQHpGoppZ
	 EtbfLvKPyVrBF7Icc8BAKoV1Sr+6jC5pi2Whqf67I3VfeuAQGeuz2fQJledxN8ID7P
	 ND6zwJUsuNKq8AYcYtntB8d44nGCiB/U8m+WxCKdpRvd4HC2bqy5oGVnO2A2bQIWYI
	 o1/scTKKei6f/6PK0s9itj8gVDrUPbly5RpYelcta2EZWDV76nVahSAKzRaGErfVLu
	 GxuIcwTGnYffjjDXb8rmEvT3D0Xhl/b3LydSu153WhDkwQPnTvD/5bkiF2Ahcuo9ql
	 ijFMzy4ivJcyA==
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 8/9] rust: drm: Add JobQueue
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Philipp Stanner <phasta@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Matthew Brost <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Lyude Paul <lyude@redhat.com>, 
 "Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 rust-for-linux@vger.kernel.org, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, rcu@vger.kernel.org
In-Reply-To: <20261222101534.620641-10-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-10-phasta@kernel.org>
Date: Mon, 28 Dec 2026 14:12:47 -0300
Message-Id: <179847796789.342738.2129840037042461566.b4-review@b4>
X-Mailer: b4 0.15.2

On Tue, 22 Dec 2026 11:15:34 +0100, Philipp Stanner <phasta@kernel.org> wrote:
> diff --git a/rust/kernel/drm/job_queue.rs b/rust/kernel/drm/job_queue.rs
> new file mode 100644
> index 0000000000000..9fd5c18305b0d
> --- /dev/null
> +++ b/rust/kernel/drm/job_queue.rs
> @@ -0,0 +1,864 @@
> [ ... skip 174 lines ... ]
> +    ///
> +    /// This action can race with the fence being signaled. An already signaled
> +    /// dependency fence is treated as success, even if the fence was signaled
> +    /// with an error. JobQueue will nevertheless try to run the job in the
> +    /// latter case.
> +    pub fn add_dependency(&mut self, fence: &Fence) -> Result {

We need a way to do this that can't fail, otherwise intra-batch dependencies
will not work. If job B depends on job A, we only get A's fence after A has
been submitted. But by then, the whole batch must go through, otherwise we end
up with a partial submission.

Can you split the allocation out of this function, like you already do for
fences? e.g., assuming a batch of jobs A and B, where B depends on A:

// Before submitting anything, can still fail.
let mem = job_b.new_dependency_allocation()?;

// After job A was submitted, can't fail.
job_b.add_dependency_with(&fence_a, mem);

JFYI, we have a patch for this in our downstream code. Up to you on whether
you'd rather do it yourself.

> [ ... skip 173 lines ... ]
> +                fence.signal(Ok(()));
> +
> +                // Drop here directly if possible. Otherwise, let the DropWorker
> +                // take care of it.
> +                if core::mem::needs_drop::<T::JobDataType>() {
> +                    jq.drop_list.push_back(job);

I think we should wake up the drop worker here, no? Otherwise the drop
might be delayed until the next job completes?

Actually, perhaps we need to run the drop worker after we have dispatched
all jobs we currently can to the driver. Then a single call can pick up any
that might have completed during run_job() itself.

(Note that completing a job in run_job() happens for every single async
VM_BIND job in Tyr)

> [ ... skip 281 lines ... ]
> +    }
> +}
> +
> +impl<T: JobQueueOps + Send + Sync> JobQueue<T> {
> +    /// Create a new JobQueue.
> +    pub fn new<E>(

This has to be unsafe fn, with the requirement being not leaking the queue
with mem::forget and friends. This same requirement is already found in a
few places in the kernel, and it applies here too.

> [ ... skip 132 lines ... ]
> +    ///
> +    /// This signals the associated fences with the `Ok(())` status.
> +    ///
> +    /// This function tells the implementation that there is now more capacity
> +    /// for more jobs to be run.
> +    pub fn complete_jobs_up_to_seqno(&self, seqno: u64) {

Can this take a Result, please? We might want to signal with an error.

> [ ... skip 70 lines ... ]
> +                let fence = job.fence.as_ref().expect("fence not present");
> +                fence.signal(Err(self.err));
> +            }
> +
> +            drop(drop_list);
> +            drop(waiting_jobs);

Shouldn't these be signaled too, like the running jobs above? Otherwise I
think this will flood the log with this error, once per waiting job:

pr_err!("DriverFence drops unsignaled. Danger of memory corruption!\n");

But dropping a queue that still has waiting jobs is not a driver bug, more
like normal behavior?

Also, IIUC, each of these drops will wait for a full grace period, one
after the other. Can we signal all the jobs first, and only then drop them?
Then a single grace period covers all of them.

Note that the loop above also waits once per job, since it drops each running
job right after signaling it.

The rest of the code looks good AFAICT.

-- 
Best,
Daniel

