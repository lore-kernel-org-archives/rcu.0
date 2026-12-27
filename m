Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403558;
	b=tJbtm4rj4zG/7SSTV7IbElnbanKwZWcfMxjjHbVrKJ6Rx8rrZVF9GegWCHBbTWQwkWOW
	 GiQaCZDoym3FhweszgJ5K8s65ulrZSVx7BNBxjqfpQ14i7G0pWvgs5hgB+uwkxgh0XRPy
	 GBteoizTmzYiOMpZTbX02DH6O1Uo6vecCe+bxVhvoXESxfRwAXa13pPI6lRzyAT/+CY/w
	 +HDKoUsaqfyQHU9AjDQWPYKBmigzHXJeMHGH2U1s+tCc3NKKhhHPixCOYdN86gULfVujl
	 7ejdemZRGuujAgAukeHNnEeh4/jRBJLRy8xuF3YlBGSMbHM0VIQU4FjY2Vn1Kl6EyEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403558;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hk1EcXDUIFroQ//V/LOiKrA6b4MU1oNio3mIL4NPS9w=;
	b=lWmNE6xzPpZQru8QSBxv/CW8yyrbQiynIgBLHGG/Ypc1FCNZn6k6UvmL2DpeVu0RtXsQ
	 M8c6BMfpw+ej9AzvjbBp8XYsjIJkv5qO4hi+ZXoQNLSDOjU2D/SfZb6laBM9ozHBdIof/
	 ziZislKp95X18HN0rJgprgBzZkBgcGFNzm28U3VpXzgxjMl7+mqjwIhVhJJAXHNKzY6Kt
	 osPKqG2Ez9xrk6YUPfVeNCWpdKsv7LbqgnRf3klM/BkGRNxumv9GqsBdi0riYbPp5LMYj
	 DzSSs5E9kYyn5fpfDTi0VB8Qg43q1cCLBkRkMV517+ERQlJdF6DadQ6qv2ErRbIdagQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=O8glIC77;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2023606A31F;
	Sun, 27 Dec 2026 20:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2023606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=O8glIC77
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1798403550;
	bh=hk1EcXDUIFroQ//V/LOiKrA6b4MU1oNio3mIL4NPS9w=;
	h=From:To:Cc:Subject:Date:From;
	b=O8glIC775WZ3MwDGDUG0SIwGm3erVQpUqmdx54CdoelfkAg3nRMEsImQbv6e9Ju7C
	 R/vEOlAuAGfjQBYp47SvIxzqLF3oIbm3eNFTRDk0QJMqwm1kTORnNRQD5JgdghIetS
	 izCIf+U+qBPK2fP4fhWF9ksZoFMKho1mTmeVl0lHwG/Q4g+HmwG/bXsIA2K41r+yam
	 uQ2y6GNR9L+0Shhu/81Cfm/9R1yfJGPj26qV5rMThBGpz8b98Mptr8gmCqoq1OYCL8
	 DUxTYa+Oke5g4eUsW8qmUtdZTphkRccNv/2vGvWy0ffmsRdqn/bBsgCpxQ8taig+Z0
	 2LltEc12o7AWQ==
Received: from thinkos.internal.efficios.com (unknown [146.71.12.245])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jyB3d6Gpjzkb0;
	Sun, 27 Dec 2026 15:32:29 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alan Stern <stern@rowland.harvard.edu>,
	Andrea Parri <parri.andrea@gmail.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>,
	lkmm@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>,
	linux-parisc@vger.kernel.org,
	linux-arch@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	netdev@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>
Subject: [RFC PATCH 0/4] rcu: Order initialization before the stores after rcu_assign_pointer()
Date: Sun, 27 Dec 2026 15:32:22 -0500
Message-ID: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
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

On arm64 and parisc, the memory model allows an RCU reader to see an object
before its initialization. The reader would then follow an invalid pointer,
and could crash the kernel.

This needs an updater which does two steps in the same critical section:

- it publishes an object with rcu_assign_pointer(),
- it then stores a pointer to this object in another place, without
  rcu_assign_pointer().

rcu_assign_pointer() orders the initialization of the object before its own
store, but not before this later store. These updaters do the two steps:

- RCU lists, when an entry is added and the entry before it is then
  deleted: sctp, nf_tables, mac80211 and TCP congestion control.
- RCU lists which are also read backward. list_add_rcu() alone does both
  steps, for ->next and then for ->prev: the namespace tree.
- rbtrees, when the insertion does a rotation: xfrm and nexthop.

Only the list users in networking and most users of the rbtree were
checked. Other code can have the same problem.

The comment of RCU_INIT_POINTER() allows the second store without any
ordering. This was correct until v3.15, when rcu_assign_pointer() had a
write barrier. Commit 88c1863066cc ("rcu: Define rcu_assign_pointer() in
terms of smp_store_release()") replaced it with a store-release. The order
was lost on arm64 then, and on parisc in v5.9. This series gives it back,
and keeps the store-release. The other architectures did not lose it.

This was found by reading the code. The Linux kernel memory model (LKMM),
the arm64 model of herd7 and the PA-RISC 2.0 manual allow it. It was not
reproduced on hardware, and I know of no report.

The patches do the following:

- Patch 1 adds smp_wmb__before_release(). It is a write barrier on arm64
  and parisc, and is empty on the other architectures.
- Patch 2 adds it to the LKMM.
- Patch 3 uses it in rcu_assign_pointer(), with litmus tests.
- Patch 4 fixes the ->prev updates for the readers which walk a list
  backward.

The cost is one more "dmb ishst" on arm64, and one more "sync" on parisc,
for each rcu_assign_pointer() of a pointer which is not a constant NULL. In
an arm64 defconfig, without drivers/ and arch/, this adds about 1270
barriers. I did not measure the cost at run time.

Two other ways add fewer barriers on arm64. Neither covers the code which
has its own RCU lists and trees. This is why the fix is in
rcu_assign_pointer() for now. One of them could replace it later, once the
users are checked:

- Use the new barrier only in the RCU list and rbtree functions.
- Use a store-release in the RCU deletion functions. This needs no new
  barrier function. But it adds a barrier to each deletion on architectures
  which do not have the problem, such as riscv and powerpc. The rbtree
  would need its own fix, in the rotations.

The patches are marked for the stable kernels. Patches 1 and 2 are there
because patch 3 needs them.

Question for the reviewers: is the cost in rcu_assign_pointer() acceptable
on arm64 and parisc for now, or do you prefer one of the two other ways?

Request to the arm64 and parisc maintainers: could you please test this
series? It was not run on these architectures. These results would help:

- a build and a boot test,
- the cost of the new barrier, for a workload with many RCU updates,
- if you know it, whether your CPUs reorder a store-release and a later
  store in practice.

Testing: each patch was built on x86-64. The series adds no instruction
there. On arm64, the main directories were compiled, but no kernel was
linked. parisc was not built, and nothing was booted. The ordering was only
checked with herd7.

This series was developed with assistance from an LLM.

Based on v7.4.

Mathieu Desnoyers (4):
  locking/barriers: Introduce smp_wmb__before_release()
  tools/memory-model: Add smp_wmb__before_release()
  rcu: Order initialization before the stores after rcu_assign_pointer()
  rculist: Fix the ->prev updates for the readers of
    list_bidir_prev_rcu()

 Documentation/RCU/whatisRCU.rst               |  3 +-
 Documentation/litmus-tests/README             | 11 ++++++
 .../rcu/RCU-list-add+assign+del.litmus        | 38 +++++++++++++++++++
 .../rcu/RCU-list-add+release+del.litmus       | 38 +++++++++++++++++++
 .../rcu/RCU-rbtree-link+assign+rotate.litmus  | 35 +++++++++++++++++
 .../rcu/RCU-rbtree-link+release+rotate.litmus | 34 +++++++++++++++++
 Documentation/memory-barriers.txt             | 24 ++++++++++++
 arch/arm64/include/asm/barrier.h              |  3 ++
 arch/parisc/include/asm/barrier.h             |  6 +++
 include/asm-generic/barrier.h                 | 33 ++++++++++++++++
 include/linux/rculist.h                       | 13 +++++--
 include/linux/rcupdate.h                      | 10 ++++-
 scripts/checkpatch.pl                         |  1 +
 .../Documentation/explanation.txt             | 10 ++++-
 .../Documentation/herd-representation.txt     |  3 +-
 .../Documentation/litmus-tests.txt            |  7 ++--
 tools/memory-model/Documentation/ordering.txt |  5 ++-
 tools/memory-model/Documentation/recipes.txt  |  7 ++--
 tools/memory-model/linux-kernel.bell          |  1 +
 tools/memory-model/linux-kernel.cat           |  3 +-
 tools/memory-model/linux-kernel.def           |  3 +-
 21 files changed, 270 insertions(+), 18 deletions(-)
 create mode 100644 Documentation/litmus-tests/rcu/RCU-list-add+assign+del.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-list-add+release+del.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-rbtree-link+assign+rotate.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-rbtree-link+release+rotate.litmus


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

