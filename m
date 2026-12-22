Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934568;
	b=KRh/s+ly1vNo9vaAGH9ssEWIwIwSKbrcOrmHj2jJc9cPml+1wiXa3bgI75Upx41KPW5p
	 LcH+g6FO+QuIquaCHN8zMAA0xJFsbbxHwLeapnEnCC051xzwHFvQg7R+NVlAn0qhsVZkM
	 COCOil+UBmCRvUxZR9TfN+8AploivD9Y2CbCaI2/wr/hlxXXNhgHZgLksDWt7ed/3jYh/
	 8Pz4KUbmUF/hzx6I9EH65XYjPNaKN8NhY90/4Q6AdkOiSYm2CW/uTUceRMLwYIo85RKBL
	 HhoEDYyu1QwvnR7mZwHSVOtjyZO7qmCONzWn3U+e8oJTFpLN96sIT0QGPTAqGl3JXgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nWy6CCDElvi3CmoWkRiXsc86LVWmo2GSFfQGkC8Moto=;
	b=XwRApEm4FpwrwWBQ/IlBeuvvp87JewLx9Ph5wS7oFQm0fXKYBSq9DTmznU2xuH6kRk+N
	 wC+d2uCHqhBUxNubEGiPRj0OJgec0Ru//MmeMg7gEA4+/D0wKx+Pn5voO1Ma0NCesX9gQ
	 4gnqECtHrahjV8ZZhgTJi8IGerBFpX7F5fOT1upWn1H4L3AbL6TW4YC2u6JnlrtJTHnIb
	 QwI1bnU3mk0O61yJt2zIk1YIx43DgpHtQNHJxi9jtjeP/o+Cp0sySx1hOXdFie+vW88YR
	 8cLlI6MPJceeHU+2i2AxS9HtBkNrFi4n0pZFOycO7d0lNfKKXnQjnXvxZbaHfxWEQUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGnMID4Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B137B606A334;
	Tue, 22 Dec 2026 10:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGnMID4Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C6A31F000D9;
	Tue, 22 Dec 2026 10:16:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934568;
	bh=nWy6CCDElvi3CmoWkRiXsc86LVWmo2GSFfQGkC8Moto=;
	h=From:To:Cc:Subject:Date;
	b=dGnMID4YmHJCLx3DYsgokKT6qCiXVDRxnIkyLaVY4DNnS46r7e4qaAdVtiOEgibdx
	 +x/IzHrRPgjx7itgfcY41WDbpVMV2EsakA4ONgUkQv5mNkYoswecDrH+QouBm5Bmo2
	 zygQ2Snhq41cfIDAW0mGSu9+byLXhqh1CKvxGPPjSgGz3zlHc5vEhNdc4/imhqaEk2
	 At2hU1Uhp/tOT9OF6OzTNa2c5Nr2ALw9bMvSPsSsPjzd6xJX82cks6aGgVQxf5DtP6
	 ru5HCiHaIaKRgZlyc9B03llqu7Y09m4VZjj2Z65sBrm9XwblzDzAWe0Q1wUq6OOtPu
	 5rmp6oT/WEhhA==
From: Philipp Stanner <phasta@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Lyude Paul <lyude@redhat.com>,
	"Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>,
	Boris Brezillon <boris.brezillon@collabora.com>
Cc: rust-for-linux@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	rcu@vger.kernel.org
Subject: [PATCH v4 0/9] rust: Add drm::JobQueue
Date: Tue, 22 Dec 2026 11:15:26 +0100
Message-ID: <20261222101534.620641-2-phasta@kernel.org>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Changes in v4:
  - Plaster functions with #inline
  - Fix broken documentation links
  - Fix NonNull leak problem. (Gary)

Changes in v3:
  - Add and use RcuState, an RCU grace period identifier and waiter.
    (Gary)
  - Use task::Poll for the fence status. (Gary)
  - Use jq.park() in jq::drop().
  - Update docu and commit messages to reflect the handling of
    dependency errors.
  - Add TODO for dependency errors.

Changes in v2:
  - Fence:
    - Use cond_synchronize_rcu() to speed up fence dropping. (Gary)
    - status(): Don't lock anymore, since I fixed the misordering
      in C [1].
  - JQ:
    - In v1, jobs could be forgotten without being submitted, causing
      UAF. Fixed it by incrementing the atomic by 1, decremented then
      later in submit.
    - Fix bug where I was holding the lock while dropping stuff. (Younes)
    - Add support for park() and unpark() for Tyr.
    - Do not check for parked (revoked) in DropWorker, so that a
      park()ed JQ can continue to drop. Is safe thx to drop order.
    - Use our own workqueues, with MEM_RECLAIM flag set for the submit
      workqueue.
    - Rename SubmitWorker consistently to RunWorker. Now, submit always
      means job.submit(), and run always means run_job().
    - Add max_capacity, so you can never submit jobs that are too
      expensive.
    - Dependency fences:
        - Do not kill the JQ anymore if dependencies got signaled with
	  an error. Just run these jobs anyways, like drm_sched. (Boris)
	- Thus, remove the kill() callback.
	- In a future extension, we can pass the error codes through a
	  suitable data structure to the driver in run_job().
	- Why was this done? To be discussed in detail, but implementing
	  it like this allows us for centralizing dep error handling in
	  run_job(), *if* drivers should care. As far as can be seen in
	  the DRM drivers, they don't.
	  And if they do we would have to come to a common position
	  about fences' errors' meaning.
	  So the proposal is to upstream it like this for now to unblock
	  Tyr. Dependency error checking can then be added once our
	  discussions reached a common ground.
  - Fix CLIPPY warnings.
  - Update the docu to reflect the points above.
  - Update the doctest examples accordingly.

Changes since RFCv7:
  - Write a bunch of documentation, mostly about the kill() backend_ops.
  - Add creations of own work_queues (requires some work with the life
    times still; last relevant TODO AFAICS).

[1] https://lore.kernel.org/dri-devel/20261120111615.2940647-2-phasta@kernel.org/


Depends on the workqueue series:
https://lore.kernel.org/rust-for-linux/20261020-rust-workqueue-v3-0-ea7c74d02068@google.com/

Last RFC:
https://lore.kernel.org/dri-devel/20261103153138.1087330-2-phasta@kernel.org/

Repo:
https://gitlab.freedesktop.org/pstanner/linux-drm-work/-/tree/jobqueue-jobqueue-v3?ref_type=heads

Philipp Stanner (9):
  rust: rcu: Add RcuState
  rust: DmaFence: Implement Deref for FenceContext
  rust: DmaFence: Add ID accessor for FenceContext
  rust: DmaFence: Don't drop on signal
  rust: DmaFence: Replace call_rcu() with RcuState
  rust: DmaFence: Replace is_signaled() with status()
  rust: DmaFence: Pass result in callbacks
  rust: drm: Add JobQueue
  MAINTAINERS: Add drm::JobQueue to drm_sched's entry

 MAINTAINERS                      |   1 +
 rust/helpers/rcu.c               |   5 +
 rust/kernel/dma_buf/dma_fence.rs | 254 ++++-----
 rust/kernel/drm/job_queue.rs     | 864 +++++++++++++++++++++++++++++++
 rust/kernel/drm/mod.rs           |   4 +
 rust/kernel/sync/rcu.rs          |  37 ++
 6 files changed, 1041 insertions(+), 124 deletions(-)
 create mode 100644 rust/kernel/drm/job_queue.rs

-- 
2.56.0

