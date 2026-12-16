Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425129;
	b=KXg0YP34oiKMpqv9aI9kANEW0ef8XddI8DPfU8MGdstbtmoI85PuHidzHu/HmIaHGAuo
	 4cTjyekJWX7XPxLJVjRDke9LgBFimJDryZygmg8IWvK8pVy8L0tujCd+edC1BA4SvFpvF
	 A8wPiC4BlES8FUSb35L6hNdAi9adCgE5qf3TpZgVoFD6jQj64CumkXM3WLiqDVg0zyKVk
	 2sVkUTvgn4+XJS049ninnOhi9l+XwwdH8i6SZnhev6buEOVdiYkP9zVTRtGHjk35gCqvr
	 0PZnujyQDZ3A4/nssOiRhRQrMVgjz215r7hw99+MwvpRX5T5RLFD0aN1EqxyJa4mu3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425129;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=ZeSNwTbrsBZeRv8m1xb9YYkyeJfpKgqhpa3WZJI4IiE=;
	b=OvSwoayL4s7tY9i8VPy49r84/bHidWLaS2cL5Zhm5IEF4+2GkfmXoK6YwotKgM/JvDje
	 CHcz5byxEiH57r73ZcbSaM9OKpS0kSyDBlq+d1Hk9GJtBUmedgf5Yjpf/mS4oLHs6G91Z
	 ux5vY7LUDkdWm5gQwzbmiUpshdO4r6ziPOGnbpMnoJxhjHD8cXwUlMVhbNC+eflpRcYAf
	 1Lr0+BPqhOiWTYqkSXUFDEN4HzlX5RSmlxN9aUtkodmPUiQyhScfcUCKRj6mmA+3sG4QS
	 +YFZNGQ+kN0NJ51RSDh5PL6FM75GzKpPYwdXZKGbCF3Jisqmy8AQlVZuM6c+0lC6vOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B5YhuPRD;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93D7606A322;
	Wed, 16 Dec 2026 12:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93D7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B5YhuPRD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797425129; x=1828961129;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ZeSNwTbrsBZeRv8m1xb9YYkyeJfpKgqhpa3WZJI4IiE=;
  b=B5YhuPRDNkHq0Tnh92eNhVkqxbgwtOGlwV/BChQjFU3QdldBRYTGoYpR
   3ETu/56QVeHvSoU6JxAnyhdDeX2SZlIT33PhYr7Q/2tbsw2KJVjqYfssD
   V6Fhiw33RzAH4ZC+F4F7h174/8ueEsbj6n3r8j85/RSFG32O/u9x2lUfh
   Hsc7MQZ9Z56IJ12tUL/ZYp66gTaR80x52esoAEgI3q33UfWbhGRrgubLg
   tW43NuP4NPs5hygnYew8ZiaJMAjurVcIAyaTbDAivFwnTsILdozvGTfuA
   HG1DmVgcNDliPas4EuVnDKEOz/SH0FPcBD1SLanUIccJuVlMx7WVFxq3u
   g==;
X-CSE-ConnectionGUID: iQGMi3DURmeVFEJ9gbnmGg==
X-CSE-MsgGUID: +9qYHE6ATU64xCju4+u/ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6640824"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6640824"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:45:28 -0800
X-CSE-ConnectionGUID: kWTXe4EtTGycrA5CSZtung==
X-CSE-MsgGUID: s31shc4nRu2XdDWqHDG0Rw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17281644"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa004.fm.intel.com with ESMTP; 16 Dec 2026 04:45:25 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id CCBD399; Wed, 16 Dec 2026 13:45:23 +0100 (CET)
Date: Wed, 16 Dec 2026 13:45:23 +0100
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yuanhe Shu <xiangzao@linux.alibaba.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcu: Drop the rcu_node lock before dumping
 blocked-reader stacks
Message-ID: <ayKH47BJ9Q3KSAo9@black.igk.intel.com>
References: <20261215113009.2258889-1-xiangzao@linux.alibaba.com>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215113009.2258889-1-xiangzao@linux.alibaba.com>
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7, 02160 Espoo

On Tue, Dec 15, 2026 at 07:30:09PM +0800, Yuanhe Shu wrote:
> rcu_print_detail_task_stall_rnp() holds the leaf rcu_node lock across
> sched_show_task() for every task blocking the current grace period.
> On a slow console, another CPU trying to acquire the same lock, for
> example in rcu_note_context_switch(), can spin with interrupts disabled
> long enough to trigger a hard lockup warning.
> 
> A crash on a 6.6 kernel shows the two sides.  The same failure mode was
> reproduced on v7.4-rc6, with the waiting CPU spinning in
> rcu_preempt_deferred_qs_irqrestore().  The printing CPU holds rnp->lock
> with interrupts disabled while blocked on the serial console:
> 
>   io_serial_in
>   serial8250_console_write
>   console_unlock
>   vprintk_emit
>   sched_show_task
>   rcu_print_detail_task_stall_rnp
>   print_other_cpu_stall
>   check_cpu_stall
>   rcu_sched_clock_irq
> 
> Another CPU of the same rcu_node, preempted inside an RCU read-side
> critical section, spins on the same lock with interrupts disabled and
> trips its hard lockup detector:
> 
>   native_queued_spin_lock_slowpath
>   _raw_spin_lock
>   rcu_note_context_switch
>   __schedule
>   preempt_schedule_irq
>   avc_has_perm
>   security_file_lock
>   fcntl_setlk
>   __x64_sys_fcntl
> 
> Commit 3caa973b7a26 ("rcu: Call touch_nmi_watchdog() while printing
> stall warnings") touches the watchdog on the printing CPU.  This does
> not help CPUs waiting for the lock.  The report linked below illustrates
> this problem in a related path, print_cpu_stall_info().
> 
> As in rcu_print_task_stall(), take task references under the lock and
> drop it before printing.  Use the same eight-task limit per leaf
> rcu_node as rcu_print_task_stall(), which snapshots the same blkd_tasks
> list.  Stop at the first additional task and report truncation instead
> of walking the rest of the list under the lock.
> 
> A reader might leave its critical section or exit before the dump.
> sched_show_task() skips tasks whose stacks are already gone.

You may also review and test this series

https://lore.kernel.org/printk/cover.1796617059.git.chris@chrisdown.name/

that targets slow consoles.

-- 
With Best Regards,
Andy Shevchenko


