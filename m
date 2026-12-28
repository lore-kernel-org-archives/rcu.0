Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798429134;
	b=SMUO+efuJ/11AKAi+F48jdCYes5vwVhqmq2rgMGEdX+jFZqqhoWKQhAutxTR5CwMDn/0
	 dQumtw0q/guQniuE2BN5/LajJSGY9MLQ8oDH1bYTrIRmPa/HIGtY/WIks/mc/O1Y3KLTV
	 0eqA4SZHidmI6ki7va0gET6BPZ69Vq5GO+c0IXPP37/OD0IM9inh0q0EwSE8K6JivE0qP
	 iPCrOfAve6fbwqoctISnNaRb+KHbyo5QF8GM6XRxwD+hgdFgBdQM5P9rq1VNVbwtT+YxI
	 I6vLP0x4A4vQvLduuTo/BQaLSDt6k3KvrbIAT9QFNycmXssRySVIAgd0iwQaBe0UE1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429134;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=y/Tda/Vrf/gWy0gMaGFKAMrCzriWyb39Ue2/9LelXMI=;
	b=tVp6vWPCp5Xn9g65nVtJWm7akBp+/ltlOXtB0rUp0YLEgiJKE2m+GWmEo5gNDb5eCLbT
	 P9vUVDihjz03+BtZZaUlR+ywsBnc19g4N/b8jtxDzACJhJGZCUNZU3EQwfQNt+mxsXjCJ
	 rjSxdtIzJM1wtq8LAfFxMTYvfXxPU67c8/rZ391ZqEoKNNI9EayqAtY/6aoCVssQTH3KR
	 9Fkkpcz0eFKDZcxjPoNfCz8EeTQdZcXs2i4NvdD1/idzuRiceM5usgZHgUhthjv8qaG3p
	 flTRxObPXioLL/O7oRXdIoJjWuhYnDzlhkQD6YNUkTJUHH7nvvoxyL6H9QO15jVzwOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wo+pzdeY;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585B8606A682
	for <rcu@vger.kernel.org>; Mon, 28 Dec 2026 03:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585B8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wo+pzdeY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798429134; x=1829965134;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=y/Tda/Vrf/gWy0gMaGFKAMrCzriWyb39Ue2/9LelXMI=;
  b=Wo+pzdeY4wmK/I7QMTBh1SbSHp/zupH57d4kut+yV6KuAYRgTEnhit6e
   DSo2n6AysmdorkZz+WTJi69oGInJi0uuI7Xlyw5O8SeGmrVg183Omenxj
   RSUKh8kHemFSlEEF11ehiBBTg6hipl7bHm3IyBalaqwxz+hlqf1cpI+TZ
   W/wr6Lx37Eo490O1KT0gG7rknGksuNUdSkglsvFUDiTM2s3Cw9IBwnt0E
   PeIfc9tWLJVWrx6mi5BN/A833bzs8xJbXbwV8h0Yz77R3Y6p4DSSdWO4G
   LOPc1FS3nQnzLTILqa+6pGrkOGfbsKIRez+W3BjxibHMaICq1NOY5RrjJ
   g==;
X-CSE-ConnectionGUID: 9B0ilrM7REewLLT7NHO4lg==
X-CSE-MsgGUID: qWSG5L6fRT2jUhPd+UIX5A==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7282870"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7282870"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 19:38:53 -0800
X-CSE-ConnectionGUID: XwWTdIRmTYGTJgVvSt81cA==
X-CSE-MsgGUID: jjv2maw/TWyC0snpg3ErIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="19913160"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 19:38:50 -0800
Date: Mon, 28 Dec 2026 11:38:47 +0800
From: kernel test robot <yi1.lai@intel.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, Boqun Feng <boqun@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	rcu@vger.kernel.org, yi1.lai@intel.com
Subject: [linux-next:master] [hazptrtorture]  3be80a5580:
 WARNING:at_include/linux/cpumask.h:#hazptr_torture_do_pending
Message-ID: <20261228101755.1807d067-lkp@intel.com>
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


Hello,

kernel test robot noticed "WARNING:at_include/linux/cpumask.h:#hazptr_torture_do_pending" on:

commit: 3be80a558054d1abcd9e5f9aa0f731a14e75bd9e ("hazptrtorture: Add kthread to release deferred hazard pointers") https://git.kernel.org/cgit/linux/kernel/git/next/linux-next.git master

[test failed on linux-next/master 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

in testcase: trinity
version: 
with following parameters:

	runtime: 300s
	group: group-02
	nr_groups: 5


config: i386-randconfig-015-20260807
compiler: gcc-14
test machine: qemu-system-x86_64 -enable-kvm -cpu SandyBridge -smp 4 -m 16G

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261228101755.1807d067-lkp@intel.com


[    6.140220][   T66] ------------[ cut here ]------------
[    6.142681][   T66] cpu >= bits
[    6.142688][   T66] WARNING: include/linux/cpumask.h:147 at hazptr_torture_do_pending+0x8c/0x130, CPU#3: hazptr_torture_/66
[    6.146473][   T66] Modules linked in:
[    6.147555][   T66] CPU: 3 UID: 0 PID: 66 Comm: hazptr_torture_ Not tainted 7.4.0-rc1-00010-g3be80a558054 #1 PREEMPTLAZY  ff1d19273f097df135afe8d3b1998f7e043681f1
[    6.151378][   T66] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[    6.154015][   T66] EIP: hazptr_torture_do_pending (linux/cpumask.h:147 (discriminator 1) linux/cpumask.h:154 (discriminator 1) linux/cpumask.h:365 (discriminator 1) rcu/hazptrtorture.c:464 (discriminator 1))
[    6.155555][   T66] Code: bc db 89 de 83 fb 07 77 7e 8d 55 f0 89 d8 e8 2b ff ff ff 8d 4b 01 83 fb 07 75 c6 eb d7 83 fe ff 74 1d 8d 5e 01 83 fe 07 76 09 <0f> 0b b8 08 00 00 00 eb 2c b8 08 00 00 00 83 fb 08 75 04 eb 20 31
All code
========
   0:	bc db 89 de 83       	mov    $0x83de89db,%esp
   5:	fb                   	sti
   6:	07                   	(bad)
   7:	77 7e                	ja     0x87
   9:	8d 55 f0             	lea    -0x10(%rbp),%edx
   c:	89 d8                	mov    %ebx,%eax
   e:	e8 2b ff ff ff       	call   0xffffffffffffff3e
  13:	8d 4b 01             	lea    0x1(%rbx),%ecx
  16:	83 fb 07             	cmp    $0x7,%ebx
  19:	75 c6                	jne    0xffffffffffffffe1
  1b:	eb d7                	jmp    0xfffffffffffffff4
  1d:	83 fe ff             	cmp    $0xffffffff,%esi
  20:	74 1d                	je     0x3f
  22:	8d 5e 01             	lea    0x1(%rsi),%ebx
  25:	83 fe 07             	cmp    $0x7,%esi
  28:	76 09                	jbe    0x33
  2a:*	0f 0b                	ud2		<-- trapping instruction
  2c:	b8 08 00 00 00       	mov    $0x8,%eax
  31:	eb 2c                	jmp    0x5f
  33:	b8 08 00 00 00       	mov    $0x8,%eax
  38:	83 fb 08             	cmp    $0x8,%ebx
  3b:	75 04                	jne    0x41
  3d:	eb 20                	jmp    0x5f
  3f:	31                   	.byte 0x31

Code starting with the faulting instruction ===========================================
   0:	0f 0b                	ud2
   2:	b8 08 00 00 00       	mov    $0x8,%eax
   7:	eb 2c                	jmp    0x35
   9:	b8 08 00 00 00       	mov    $0x8,%eax
   e:	83 fb 08             	cmp    $0x8,%ebx
  11:	75 04                	jne    0x17
  13:	eb 20                	jmp    0x35
  15:	31                   	.byte 0x31
[    6.160478][   T66] EAX: 6443eb00 EBX: 00000009 ECX: 00000000 EDX: 00000000
[    6.162268][   T66] ESI: 00000008 EDI: b3569e50 EBP: b47d7f68 ESP: b47d7f58
[    6.164083][   T66] DS: 007b ES: 007b FS: 00d8 GS: 0000 SS: 0068 EFLAGS: 00010202
[    6.166050][   T66] CR0: 80050033 CR2: 00000000 CR3: 02c0b000 CR4: 00040690
[    6.167863][   T66] Call Trace:
[    6.168721][   T66]  kthread (kthread.c:436)
[    6.169778][   T66]  ? hazptr_torture_do_one_pending (rcu/hazptrtorture.c:448)
[    6.171317][   T66]  ? kthread_affine_node (kthread.c:378)
[    6.172621][   T66]  ret_from_fork (x86/kernel/process.c:158)
[    6.173784][   T66]  ? kthread_affine_node (kthread.c:378)
[    6.175112][   T66]  ret_from_fork_asm (x86/entry/entry_32.S:736)
[    6.176337][   T66]  entry_INT80_32 (x86/entry/entry_32.S:940)
[    6.177560][   T66] irq event stamp: 22055049
[    6.178727][   T66] hardirqs last  enabled at (22055065): __up_console_sem (printk/printk.c:347 (discriminator 1))
[    6.181038][   T66] hardirqs last disabled at (22055104): __up_console_sem (printk/printk.c:345 (discriminator 1))
[    6.183398][   T66] softirqs last  enabled at (22055094): __do_softirq (softirq.c:703)
[    6.185570][   T66] softirqs last disabled at (22055073): __do_softirq (softirq.c:703)
[    6.187769][   T66] ---[ end trace 0000000000000000 ]---
[    8.087550][   T46] e1000: eth0 NIC Link is Up 1000 Mbps Full Duplex, Flow Control: RX


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261228/20261228101755.1807d067-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


