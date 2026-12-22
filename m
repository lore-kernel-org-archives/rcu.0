Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946478;
	b=cxzB4u3YnZU1UjrHRjzSib7GpnvSA+L4xDvEN6Q/nwvQKrF71DYbATVkYLEAriYJJb8f
	 FWYZ7MDjP8WadhDoe7fMAlkMqfgx7gZ/8SNBP2YZzSSXEEdyZQwMu8tbr5UnYjqriYtY0
	 gohInC3TxL7hOUcavHMJPiaFh0wbqFsCRIT7uzk8PbD3S1s0xPki9z3Vz6jMemdAEwZmr
	 oVEgHPDEYmXtAZZeapRf69baxR+UEvgcuT7EaiFtfuMcjWq5xDvk4z1lyOddeQF2h+W1a
	 WypM09tIEo44qOq1Y+Xz0V9d/fgT9/fSPjw8axKLlh1Jo4KfxC2echX6RSYRSX2v/2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2RJ8iFHOXWbLFgMT31d+V3SSqlmp7tNLAmzVUB83xHg=;
	b=DjRmhTZhoP3Bwn3rmDKW+kaBVGxyDJDMPlirhpu3hul5QGcrGMAFKQy/xz+ZC96NKhTa
	 aMy9AYQfcale5RkIpyuXBQED+2d+rxkXTgKH9NUSrTW4QL/LgfP++cBic+RqjT3cEKozx
	 SHyCC6HAgE8qEJXU5csiWjPLXJl24JZp8cFVDPVFpmUELkPWjepZY+mtZYh9PHLNz38ca
	 wvkJ8yhIn+1I03oqFrxF/sqs4vWkw/ByL+ma2wtCotT+Jux56Yvej8VuIRf1M0PlGmozq
	 dTZa1ksdj1YbSQIHClYRP00LMjvDb9DvO19saxH78b9/oHhujavGbJQGxUJsACj+6Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPesVWSd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F43F606A31A;
	Tue, 22 Dec 2026 13:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oPesVWSd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97071F000D9;
	Tue, 22 Dec 2026 13:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946477;
	bh=2RJ8iFHOXWbLFgMT31d+V3SSqlmp7tNLAmzVUB83xHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oPesVWSdaRd/xlj11JFBsiCt6z5zlLO02tzP0PmVvrDUqm54uHZiXRWzOYd2qmJAO
	 hRLa6oaY/uReHWxsI1XjeiRJb2YXyXOzvym6oo0Ct2a/zwVo5d4v9wLXtrOcvz+mOv
	 TEq43LcDD5WxmwwLdh1+BB+gRbwiXezZOoH9I4JZx1jpJi4Ta7OfftF+go3YVpgUTZ
	 4RbSYS7gCJRIC3B7cUTqUHzkdIuKBV8gepdfEpDE8yXCLwA24TPN0cElQu0dcSTRVe
	 okkkLVaZ0n6d6WicdRbjcHoDKYQlDEUq5VjBVnBDFJ8XgdudTufB1jwraXcDz2WDi+
	 2hDtjUFtLD1Rg==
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
Subject: Re: [RFC PATCH v2 04/15] rcu_txn: Test a commit from atomic context
Date: Tue, 22 Dec 2026 05:34:09 -0800
Message-ID: <20261222133421.1669848-5-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-5-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-5-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:17AM -0500, Mathieu Desnoyers wrote:
[...]

> +	/* As many cancels. */
> +	for (i = 0; i < ATOMIC_BULK; i++) {
> +		rcu_txn_init(&txns[i], GFP_KERNEL);
> +		KUNIT_ASSERT_TRUE(test, rcu_txn_reserve(&txns[i], 1));
> +	}
> +	raw_spin_lock_irqsave(&raw_lock, flags);
> +	for (i = 0; i < ATOMIC_BULK; i++) {
> +		rcu_txn_record(&txns[i], &s2, T(21), T(22), TAG);
> +		rcu_txn_cancel(&txns[i]);
> +	}
> +	raw_spin_unlock_irqrestore(&raw_lock, flags);

On PREEMPT_RT with DEBUG_OBJECTS_RCU_HEAD, the bulk steps switch
debugobjects off for the rest of the boot.  On RT, kvfree_call_rcu()
skips the sheaf path and queues a debug object for every rcu_head, and
with interrupts off under the raw lock debugobjects cannot refill its
pool on RT.  4096 kfree_rcu() calls in one raw-lock section exhaust it.
Running only this case on an RT kernel prints:

  ODEBUG: Out of memory. ODEBUG disabled
      ok 1 rcu_txn_test_commit_atomic

That doesn't warn or clear debug_locks, so expect_no_report() can't
see it, and every later test in the run loses the debugobjects checks
(rcu_heads, timers, work items).  On RT, could the bulk steps run in
groups, dropping the lock between groups so the pool can refill, with
each group still larger than what the sheaves hold?

[...]

> + * A one-record commit and a cancel each get their own step.  They install no
> + * proxy, so their descriptors owe no grace period.  They must still go to
> + * kfree_rcu(), not to kfree().

The single steps under the bit spinlock can't catch a kfree() on their
own, for the reason the next paragraph gives: each free follows its own
reserve, so the sheaves never fill.  With kfree() put back in
__rcu_txn_free_desc(), every report I got, on RT and on !RT, came from
the raw-lock bulk steps.  So the changelog's "On PREEMPT_RT, the same
holds under a bit spinlock" is not exercised by the test; a bulk step
under hlist_bl_lock() would cover it on RT (it would need the same
grouping, since preemption is off there too).

> +	for (i = 0; i < ATOMIC_BULK; i++) {
> +		rcu_txn_init(&txns[i], GFP_KERNEL);
> +		KUNIT_ASSERT_TRUE(test, rcu_txn_reserve(&txns[i], 1));
> +	}

Nit: if a reserve fails here, the assertion leaks the descriptors
reserved so far.  Cancelling txns[0..i-1] before failing would avoid
that.

Thanks,
Puranjay
