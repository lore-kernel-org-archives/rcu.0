Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946465;
	b=GTkZNwug86loRAMTZIaYSn+D57U26MO9+O2Jb9Xtz4vLJbBrWiOpjsus6p42S/Lr6xEo
	 ouKVY0eTQkc6Lv6OMoBL4LeMseHSRxSlzTZ3CZfQzJlG+MSgf9pPVgYR4pad1NM8Pzy/g
	 4o4TsQs7+2lAF6FYJykD2rMU9+sEoT+JWSz+yxpUfV7MFVOMJoEHUPC4FXIgZYv11TQI0
	 ePkDa7HqnaDJ1u4DVbDCHMH69cla9iRMuhhKFVibBAGwrNsfZsXPDMQWyTVIhE1e9e5vL
	 iPvKpaIF79zAsciM1Iy8CYwIB18XpsZtk0fcE9fG8gcUCKQ8HE8YSvulkPwGYog7Swg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XAIhgPzpdRClmTYw3bMl0ipgsQ4QHcKreAGcVHViTog=;
	b=Qsa5Szzvqf4M2kYoQWUwd8nvEjzt0cD/d7Ir4iOrVyzs9kvqELz/yo1bLe7hMHztanOf
	 lEEOshhfUSvxW9je3cVHMATK2AC02RdTp5Lb3CLSJ+uxrx4E6Qtwj2ZugW6KvTpojwZS+
	 RTL9SvkHmbnKXbL42E568M+nQMzsPavbJMGKeFNok6INBiRG1+64yqX6jyxEenzYE3BQ5
	 hkuOYfGew/sZMwEZqIgI+RRKAov7c92YeJumLamvOdzJFTidL15wEOQCkoHpCyS2Tg9uc
	 TH/hDA7XaPiJETpBKPJLEkGCJnZ1Csjdn/B51t+tw3p6Jl16Ng0hhszoe9Ubxz4oBlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fO8d8IKe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAF0606A31A;
	Tue, 22 Dec 2026 13:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fO8d8IKe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CD9A1F000D9;
	Tue, 22 Dec 2026 13:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946464;
	bh=XAIhgPzpdRClmTYw3bMl0ipgsQ4QHcKreAGcVHViTog=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fO8d8IKeB2oPSsTHPg4cxeTHNbKM8VDsWIbcLB5qhV/Qy/hB48TxxUPikTg+Uyl45
	 Fvln/ebELdCwp86cbKZlhyjMP1Lg63ec8K/xn3x03PcsGonpS6n5BDlCW4xj6Eso+c
	 9qvTxd8e7EYkDyQ1vhKGd0KcpSbMWUF2cadc4wMBudBuWHaqQ6rTdINY/f8YerX9Zo
	 m4O7+KdO/ctzgtq258gLF+ef0b+xTWehje+sA8HPoSaVWBmfUiwauecciDQfYTkkbW
	 XzV8yfVS+iTf3s4uSztLlilqPIAhe7gAVMtKOnbzmg9GS/wMg8n20Zy/3GLk82Nuht
	 zYk/Z6EC225uQ==
From: Puranjay Mohan <puranjay@kernel.org>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Puranjay Mohan <puranjay@kernel.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Boqun Feng <boqun@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Matthew Wilcox <willy@infradead.org>,
	Christian Brauner <brauner@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Andrea Parri <parri.andrea@gmail.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>,
	linux-arch@vger.kernel.org,
	lkmm@lists.linux.dev
Subject: Re: [RFC PATCH v2 00/15] RCU pseudo-transactions
Date: Tue, 22 Dec 2026 05:34:05 -0800
Message-ID: <20261222133421.1669848-1-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com>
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

Hi Mathieu,

On Sat, Dec 19, 2026 at 10:52:13AM -0500, Mathieu Desnoyers wrote:
[...]

The bugs I found, testing the series on e13d2db252dd, are in my
replies to the patches:

 - patch 8: an add, a delete and a re-add of one node in one
   transaction commit a cycle into the bucket, with no warning;
 - patch 9: a cancelled or failed add leaves the node looking linked,
   so a later delete of it corrupts the list; and a reader standing on
   a node deleted in a transaction can step onto a node that was never
   in the list (the hlist of patch 8 has the same problem);
 - patch 1: after an allocation failure, a loop in the documented
   rcu_txn_load()/rcu_txn_record_chain() style never terminates, so
   "may ignore the return values of reserve() and record()" is not
   safe advice;
 - patches 5, 7 and 10: a test that hangs with an unstable sched_clock,
   a 32-bit build failure, and a test that would run for about half an
   hour on one CPU, which is what kunit.py gives by default.

[...]

> - Where this should live (kernel/rcu/, lib/?).

kernel/rcu/ for the engine, I think.  Its correctness and its progress
rest on RCU and atomic SRCU (the resolve sections, the steal, the
batches retired through call_rcu_hurry()), so the RCU maintainers
should see changes to it.  Today get_maintainer.pl on lib/rcu_txn.c
reaches only Andrew, you, rcu@ and LKML.  The containers can stay in
include/linux/.

> - Subsystems where this could apply.

A first in-tree user, with a written account of which existing checks
it removes and which stay, would make the case better than the
samples.  For the dcache, the links are only part of what rename_lock
and d_seq protect: the name, the hash and the parent are covered by the
same retries, and taking a reference has its own check.

On the planned rcu_txn_hlist_bl: with bit 0 as the lock and bit 1 as the
tag, the engine would install record | 2 into the head (records are
16-byte aligned), which clears the held lock bit between install and
settle.  Another writer can then take the bucket lock in that window.  I
think the tag would have to be 3, or the engine would have to keep the
lock bit.  Could you post that variant?

Also, rcu_txn_hlist moves an entry to another bucket only by copying it
("delete its node and add the node of a copy"), and rcu_txn_list cannot
move a node to another list without a grace period in between.  So
"removes the need to copy data structure nodes" needs a qualifier.  How
would d_move(), which rehashes the dentry itself, fit?

> - The single SRCU domain of the resolve sections (patch 5).  Writers
>   that hold unrelated locks still wait for each other when they steal.

They do, and the wait grows with the number of CPUs.  In KVM guests on
an AMD EPYC (Zen 5) host, a lone writer's steal takes 1-2 us at 16
vCPUs and 8-16 us at 255; with a writer on every vCPU, steals take 18%
of the writers' time at 16 vCPUs and 69% at 255 (the table is in my
reply to patch 6).  Could the steal wait without a global grace-period
owner, as the per-CPU counters your v1 replies described would have?
Unrelated writers would then not serialize, though each steal would
still scan every possible CPU.

> - The write-side cost (see "Costs").  Part of it is cache misses on
>   the descriptors of the pool.  A descriptor sized for the common case
>   would touch fewer cache lines.

On a large machine the steal is most of it (patch 6 again), so I'd
look at the steal before the size of a descriptor.  The pool's
footprint is in my reply to patch 6, and the preemption-disabled
section on PREEMPT_RT in my reply to patch 11.

> - The change to the kernel memory model (patch 12).

Yes, I think it is right.  The reasons, a changelog fix and a
suggestion to send it to the LKMM maintainers on its own are in my
reply to patch 12.

Thanks,
Puranjay
