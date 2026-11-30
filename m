Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059609;
	b=Ie6Urdimm/yHEFc27CRa6MRxV37/nACsJ/xnzCTxd/ZAFx1CEQZSaO40hmo1S02rJSfq
	 80Txu7fFK0LUwVNQwcprVnFsnApz4skFBVLKk9eCry+WZYzIqf3RycfxOJavoR0hx/1iT
	 rAQVI01i97bUuytRv+mqAY3uLCpWZN/D0U5gQvsUCujPoHQ9rClld3zyPbEyqAUc+J5h9
	 PpUqcM6/npYj9YyiAhQFlyr2UKeMbdT6+gJJ/fSvmM0rce9A54H2a2Z+SEU+3tUtLyq/4
	 6HggIpdRdRYnS/xW4HeXXri/YlQKnsRKurE8eC8kYTHE3blx5pKPBKGdkQKyCil9xCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059609;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=lBZWIVPWGYyBLTSLcFR5Bbk984n9D8tmv2RlOTJWxXw=;
	b=LhBZ172L43txv6ge6d8Ci4XnPN7SW5tuoQI+oKX79jQjbTC1VufPd1WChcDwmiFtspwX
	 tS2w+HUlP1Yhb3Nsz91kEoab29eClrGcNFNiBMjM9Cvx8sk7moUxMtJENuGdMuD4RpRXl
	 RbZO/udhdA1Uug35+9rdHsc7j4ans3etFmr9S3DYTCFDkRlaIMZIZH8COUtWqQWspJwL8
	 fjZw1aywxX1AviDRPA6W/1JUS8KPHf0G89AUNoQ54knuiFWAbPvMzIOEXyMAuakgtuB3s
	 lAtHCEpgWE8gigfq2tU1Umrwi5VMwwHhBPRp2C3z9nGkp9Mh9Uuj/Baqtd1FPOP6F0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuTMQaPX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7D7606A31C;
	Mon, 30 Nov 2026 17:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuTMQaPX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97C651F00896;
	Mon, 30 Nov 2026 17:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059608;
	bh=lBZWIVPWGYyBLTSLcFR5Bbk984n9D8tmv2RlOTJWxXw=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=KuTMQaPXYqNRXdYKvx+Pze7OCcBn0dAYWryNU8dKXtPYtJzccfHOYre90aZCpP7lj
	 /zU0rPxqcroF7Nq3c7bjoFiwsx3p6fxUN813uWIcFbztwbzk6wqP1ndQtlEj6rmKSk
	 nm1U6cukRw1u8s6Zy84MPQNE7H4CXaNLN9moA6qXJAY4+zryUgETBW1FaceM0U/WmF
	 XfW7eR8YOuiTRCl45GXWY6gTIbVmAo3rXMt6NhsOfHUztbVtr8hZflAHYfOvqAJOks
	 /fu300X4fYSBdA5gCjNdtPDSw7W8lASVVh9zd96k/eWcrNBRJhPylM616lVgdW0wKw
	 KOYP7vImbra5w==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 532CCCE1678; Mon, 30 Nov 2026 09:26:48 -0800 (PST)
Date: Mon, 30 Nov 2026 09:26:48 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: kernel test robot <yi1.lai@intel.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, rcu@vger.kernel.org
Subject: Re: [paulmckrcu:dev] [EXP rcu]  68dcfb0e34:
 BUG:using_smp_processor_id()in_preemptible
Message-ID: <80328d34-ff16-4f2f-869e-cb413038fb7d@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <202611300226.2ae6e68a-lkp@intel.com>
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
In-Reply-To: <202611300226.2ae6e68a-lkp@intel.com>

On Mon, Nov 30, 2026 at 09:53:11AM +0800, kernel test robot wrote:
> 
> 
> Hello,
> 
> kernel test robot noticed "BUG:using_smp_processor_id()in_preemptible" on:
> 
> commit: 68dcfb0e34ee3a9628f6b5ce7e06931b5248bb9e ("EXP rcu: Force normal RCU quiescent state in softirq") https://github.com/paulmckrcu/linux dev
> 
> in testcase: boot
> 
> config: x86_64-randconfig-2002-20261127
> compiler: gcc-12
> test machine: qemu-system-x86_64 -enable-kvm -cpu Broadwell-noTSX,enforce -smp 4 -m 16G
> 
> (please refer to attached dmesg/kmsg for entire log/backtrace)

Good catch, fixing with attribution, thank you!

							Thanx, Paul

> If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <yi1.lai@intel.com>
> | Closes: https://lore.kernel.org/oe-lkp/202611300226.2ae6e68a-lkp@intel.com
> 
> 
> [    2.036077][   T17] BUG: using smp_processor_id() in preemptible [00000000] code: rcuop/0/17
> [    2.037258][   T17] caller is debug_smp_processor_id (smp_processor_id.c:58)
> [    2.039432][   T17] CPU: 0 UID: 0 PID: 17 Comm: rcuop/0 Tainted: G                T   7.4.0-rc2-00199-g68dcfb0e34ee #1 PREEMPT
> [    2.039444][   T17] Tainted: [T]=RANDSTRUCT
> [    2.039447][   T17] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    2.039450][   T17] Call Trace:
> [    2.039453][   T17]  <TASK>
> [    2.039459][   T17]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
> [    2.039473][   T17]  dump_stack (dump_stack.c:129)
> [    2.039480][   T17]  check_preemption_disabled (smp_processor_id.c:47)
> [    2.039493][   T17]  debug_smp_processor_id (smp_processor_id.c:58)
> [    2.039500][   T17]  rcu_momentary_eqs (rcu/tree.c:362)
> [    2.039511][   T17]  rcu_do_batch (rcu/tree.c:2675 (discriminator 31))
> [    2.039537][   T17]  ? rcu_momentary_eqs (linux/context_tracking.h:137)
> [    2.039551][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.039563][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.039572][   T17]  nocb_cb_wait (rcu/tree_nocb.h:981)
> [    2.039588][   T17]  ? rcu_do_batch (rcu/tree.c:2704)
> [    2.039618][   T17]  rcu_nocb_cb_kthread (rcu/tree_nocb.h:1015 (discriminator 1))
> [    2.039629][   T17]  ? nocb_cb_wait (linux/sched/signal.h:417)
> [    2.039637][   T17]  kthread (kthread.c:436)
> [    2.039646][   T17]  ? calculate_sigpending (linux/spinlock.h:413 signal.c:176)
> [    2.039654][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.039667][   T17]  ret_from_fork (x86/kernel/process.c:158)
> [    2.039680][   T17]  ? exit_thread (x86/include/asm/bitops.h:202)
> [    2.039695][   T17]  ? __kasan_check_read (kasan/shadow.c:31)
> [    2.039703][   T17]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
> [    2.039712][   T17]  ? __switch_to_asm (x86/entry/entry_64.S:206)
> [    2.039720][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.039733][   T17]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [    2.039766][   T17]  </TASK>
> [    2.039770][   T17] BUG: using smp_processor_id() in preemptible [00000000] code: rcuop/0/17
> [    2.071893][   T17] caller is debug_smp_processor_id (smp_processor_id.c:58)
> [    2.073264][   T17] CPU: 0 UID: 0 PID: 17 Comm: rcuop/0 Tainted: G                T   7.4.0-rc2-00199-g68dcfb0e34ee #1 PREEMPT
> [    2.073278][   T17] Tainted: [T]=RANDSTRUCT
> [    2.073282][   T17] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    2.073287][   T17] Call Trace:
> [    2.073290][   T17]  <TASK>
> [    2.073297][   T17]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
> [    2.073313][   T17]  dump_stack (dump_stack.c:129)
> [    2.073323][   T17]  check_preemption_disabled (smp_processor_id.c:47)
> [    2.073340][   T17]  debug_smp_processor_id (smp_processor_id.c:58)
> [    2.073348][   T17]  rcu_momentary_eqs (linux/context_tracking.h:137 rcu/tree.c:366)
> [    2.073362][   T17]  rcu_do_batch (rcu/tree.c:2675 (discriminator 31))
> [    2.073398][   T17]  ? rcu_momentary_eqs (linux/context_tracking.h:137)
> [    2.073417][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.073434][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.073446][   T17]  nocb_cb_wait (rcu/tree_nocb.h:981)
> [    2.073469][   T17]  ? rcu_do_batch (rcu/tree.c:2704)
> [    2.073510][   T17]  rcu_nocb_cb_kthread (rcu/tree_nocb.h:1015 (discriminator 1))
> [    2.073525][   T17]  ? nocb_cb_wait (linux/sched/signal.h:417)
> [    2.073537][   T17]  kthread (kthread.c:436)
> [    2.073547][   T17]  ? calculate_sigpending (linux/spinlock.h:413 signal.c:176)
> [    2.073558][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.073577][   T17]  ret_from_fork (x86/kernel/process.c:158)
> [    2.073594][   T17]  ? exit_thread (x86/include/asm/bitops.h:202)
> [    2.073603][   T17]  ? __kasan_check_read (kasan/shadow.c:31)
> [    2.073614][   T17]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
> [    2.073624][   T17]  ? __switch_to_asm (x86/entry/entry_64.S:206)
> [    2.073636][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.073653][   T17]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [    2.073702][   T17]  </TASK>
> [    2.076065][    T1] smpboot: x86: Booting SMP configuration:
> [    2.077396][    T1] .... node  #0, CPUs:      #1
> [    2.078742][   T17] BUG: using smp_processor_id() in preemptible [00000000] code: rcuop/0/17
> [    2.081782][   T17] caller is debug_smp_processor_id (smp_processor_id.c:58)
> [    2.082773][   T17] CPU: 0 UID: 0 PID: 17 Comm: rcuop/0 Tainted: G                T   7.4.0-rc2-00199-g68dcfb0e34ee #1 PREEMPT
> [    2.082784][   T17] Tainted: [T]=RANDSTRUCT
> [    2.082787][   T17] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    2.082791][   T17] Call Trace:
> [    2.082794][   T17]  <TASK>
> [    2.082800][   T17]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
> [    2.082814][   T17]  dump_stack (dump_stack.c:129)
> [    2.082821][   T17]  check_preemption_disabled (smp_processor_id.c:47)
> [    2.082833][   T17]  debug_smp_processor_id (smp_processor_id.c:58)
> [    2.082840][   T17]  rcu_momentary_eqs (rcu/tree.c:362)
> [    2.082852][   T17]  rcu_do_batch (rcu/tree.c:2675 (discriminator 31))
> [    2.082878][   T17]  ? rcu_momentary_eqs (linux/context_tracking.h:137)
> [    2.082892][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.082904][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.082912][   T17]  nocb_cb_wait (rcu/tree_nocb.h:981)
> [    2.082928][   T17]  ? rcu_do_batch (rcu/tree.c:2704)
> [    2.082958][   T17]  rcu_nocb_cb_kthread (rcu/tree_nocb.h:1015 (discriminator 1))
> [    2.082969][   T17]  ? nocb_cb_wait (linux/sched/signal.h:417)
> [    2.082978][   T17]  kthread (kthread.c:436)
> [    2.082987][   T17]  ? calculate_sigpending (linux/spinlock.h:413 signal.c:176)
> [    2.082995][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.083008][   T17]  ret_from_fork (x86/kernel/process.c:158)
> [    2.083022][   T17]  ? exit_thread (x86/include/asm/bitops.h:202)
> [    2.083028][   T17]  ? __kasan_check_read (kasan/shadow.c:31)
> [    2.083037][   T17]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
> [    2.083045][   T17]  ? __switch_to_asm (x86/entry/entry_64.S:206)
> [    2.083054][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.083067][   T17]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [    2.083100][   T17]  </TASK>
> [    2.083104][   T17] BUG: using smp_processor_id() in preemptible [00000000] code: rcuop/0/17
> [    2.115226][   T17] caller is debug_smp_processor_id (smp_processor_id.c:58)
> [    2.116594][   T17] CPU: 0 UID: 0 PID: 17 Comm: rcuop/0 Tainted: G                T   7.4.0-rc2-00199-g68dcfb0e34ee #1 PREEMPT
> [    2.116605][   T17] Tainted: [T]=RANDSTRUCT
> [    2.116607][   T17] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    2.116610][   T17] Call Trace:
> [    2.116613][   T17]  <TASK>
> [    2.116617][   T17]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
> [    2.116629][   T17]  dump_stack (dump_stack.c:129)
> [    2.116637][   T17]  check_preemption_disabled (smp_processor_id.c:47)
> [    2.116649][   T17]  debug_smp_processor_id (smp_processor_id.c:58)
> [    2.116656][   T17]  rcu_momentary_eqs (linux/context_tracking.h:137 rcu/tree.c:366)
> [    2.116666][   T17]  rcu_do_batch (rcu/tree.c:2675 (discriminator 31))
> [    2.116692][   T17]  ? rcu_momentary_eqs (linux/context_tracking.h:137)
> [    2.116706][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.116718][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.116726][   T17]  nocb_cb_wait (rcu/tree_nocb.h:981)
> [    2.116742][   T17]  ? rcu_do_batch (rcu/tree.c:2704)
> [    2.116771][   T17]  rcu_nocb_cb_kthread (rcu/tree_nocb.h:1015 (discriminator 1))
> [    2.116783][   T17]  ? nocb_cb_wait (linux/sched/signal.h:417)
> [    2.116791][   T17]  kthread (kthread.c:436)
> [    2.116798][   T17]  ? calculate_sigpending (linux/spinlock.h:413 signal.c:176)
> [    2.116806][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.116819][   T17]  ret_from_fork (x86/kernel/process.c:158)
> [    2.116831][   T17]  ? exit_thread (x86/include/asm/bitops.h:202)
> [    2.116837][   T17]  ? __kasan_check_read (kasan/shadow.c:31)
> [    2.116844][   T17]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
> [    2.116851][   T17]  ? __switch_to_asm (x86/entry/entry_64.S:206)
> [    2.116859][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.116872][   T17]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [    2.116904][   T17]  </TASK>
> [    2.119410][    T1]  #2 #3
> [    0.086656][    T0] Masked ExtINT on CPU#1
> [    0.086656][    T0] Masked ExtINT on CPU#2
> [    0.086656][    T0] Masked ExtINT on CPU#3
> [    2.132086][   T17] BUG: using smp_processor_id() in preemptible [00000000] code: rcuop/0/17
> [    2.119410][    T1]  #2 #3
> [    0.086656][    T0] Masked ExtINT on CPU#1
> [    0.086656][    T0] Masked ExtINT on CPU#2
> [    0.086656][    T0] Masked ExtINT on CPU#3
> [    2.132086][   T17] BUG: using smp_processor_id() in preemptible [00000000] code: rcuop/0/17
> [    2.135857][   T17] caller is debug_smp_processor_id (smp_processor_id.c:58)
> [    2.137208][   T17] CPU: 0 UID: 0 PID: 17 Comm: rcuop/0 Tainted: G                T   7.4.0-rc2-00199-g68dcfb0e34ee #1 PREEMPT
> [    2.137220][   T17] Tainted: [T]=RANDSTRUCT
> [    2.137222][   T17] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    2.137226][   T17] Call Trace:
> [    2.137229][   T17]  <TASK>
> [    2.137235][   T17]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
> [    2.137249][   T17]  dump_stack (dump_stack.c:129)
> [    2.137256][   T17]  check_preemption_disabled (smp_processor_id.c:47)
> [    2.137268][   T17]  debug_smp_processor_id (smp_processor_id.c:58)
> [    2.137276][   T17]  rcu_momentary_eqs (rcu/tree.c:362)
> [    2.137288][   T17]  rcu_do_batch (rcu/tree.c:2675 (discriminator 31))
> [    2.137314][   T17]  ? rcu_momentary_eqs (linux/context_tracking.h:137)
> [    2.137327][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.137339][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.137348][   T17]  nocb_cb_wait (rcu/tree_nocb.h:981)
> [    2.137364][   T17]  ? rcu_do_batch (rcu/tree.c:2704)
> [    2.137393][   T17]  rcu_nocb_cb_kthread (rcu/tree_nocb.h:1015 (discriminator 1))
> [    2.137405][   T17]  ? nocb_cb_wait (linux/sched/signal.h:417)
> [    2.137413][   T17]  kthread (kthread.c:436)
> [    2.137422][   T17]  ? calculate_sigpending (linux/spinlock.h:413 signal.c:176)
> [    2.137430][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.137443][   T17]  ret_from_fork (x86/kernel/process.c:158)
> [    2.137456][   T17]  ? exit_thread (x86/include/asm/bitops.h:202)
> [    2.137463][   T17]  ? __kasan_check_read (kasan/shadow.c:31)
> [    2.137471][   T17]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
> [    2.137480][   T17]  ? __switch_to_asm (x86/entry/entry_64.S:206)
> [    2.137489][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.137502][   T17]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [    2.137534][   T17]  </TASK>
> [    2.137539][   T17] BUG: using smp_processor_id() in preemptible [00000000] code: rcuop/0/17
> [    2.170391][   T17] caller is debug_smp_processor_id (smp_processor_id.c:58)
> [    2.171920][   T17] CPU: 0 UID: 0 PID: 17 Comm: rcuop/0 Tainted: G                T   7.4.0-rc2-00199-g68dcfb0e34ee #1 PREEMPT
> [    2.171937][   T17] Tainted: [T]=RANDSTRUCT
> [    2.171941][   T17] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    2.171957][   T17] Call Trace:
> [    2.171963][   T17]  <TASK>
> [    2.171970][   T17]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
> [    2.171993][   T17]  dump_stack (dump_stack.c:129)
> [    2.172005][   T17]  check_preemption_disabled (smp_processor_id.c:47)
> [    2.172025][   T17]  debug_smp_processor_id (smp_processor_id.c:58)
> [    2.172036][   T17]  rcu_momentary_eqs (linux/context_tracking.h:137 rcu/tree.c:366)
> [    2.172053][   T17]  rcu_do_batch (rcu/tree.c:2675 (discriminator 31))
> [    2.172091][   T17]  ? rcu_momentary_eqs (linux/context_tracking.h:137)
> [    2.172110][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.172129][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.172140][   T17]  nocb_cb_wait (rcu/tree_nocb.h:981)
> [    2.172165][   T17]  ? rcu_do_batch (rcu/tree.c:2704)
> [    2.172208][   T17]  rcu_nocb_cb_kthread (rcu/tree_nocb.h:1015 (discriminator 1))
> [    2.172225][   T17]  ? nocb_cb_wait (linux/sched/signal.h:417)
> [    2.172239][   T17]  kthread (kthread.c:436)
> [    2.172249][   T17]  ? calculate_sigpending (linux/spinlock.h:413 signal.c:176)
> [    2.172261][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.172281][   T17]  ret_from_fork (x86/kernel/process.c:158)
> [    2.172299][   T17]  ? exit_thread (x86/include/asm/bitops.h:202)
> [    2.172309][   T17]  ? __kasan_check_read (kasan/shadow.c:31)
> [    2.172321][   T17]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
> [    2.172331][   T17]  ? __switch_to_asm (x86/entry/entry_64.S:206)
> [    2.172344][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.172362][   T17]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [    2.172409][   T17]  </TASK>
> [    2.175476][    T1] smp: Brought up 1 node, 4 CPUs
> [    2.176601][    T1] smpboot: Total of 4 processors activated (18364.73 BogoMIPS)
> [    2.182259][    T1] Memory: 13908392K/16776696K available (96298K kernel code, 38827K rwdata, 31636K rodata, 6548K init, 15744K bss, 2790304K reserved, 0K cma-reserved)
> [    2.185443][   T17] BUG: using smp_processor_id() in preemptible [00000000] code: rcuop/0/17
> [    2.188577][    T1] devtmpfs: initialized
> [    2.188547][   T17] caller is debug_smp_processor_id (smp_processor_id.c:58)
> [    2.188577][    T1] devtmpfs: initialized
> [    2.188547][   T17] caller is debug_smp_processor_id (smp_processor_id.c:58)
> [    2.188547][   T17] CPU: 2 UID: 0 PID: 17 Comm: rcuop/0 Tainted: G                T   7.4.0-rc2-00199-g68dcfb0e34ee #1 PREEMPT
> [    2.188547][   T17] Tainted: [T]=RANDSTRUCT
> [    2.188547][   T17] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    2.188547][   T17] Call Trace:
> [    2.188547][   T17]  <TASK>
> [    2.188547][   T17]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
> [    2.188547][   T17]  dump_stack (dump_stack.c:129)
> [    2.188547][   T17]  check_preemption_disabled (smp_processor_id.c:47)
> [    2.188547][   T17]  debug_smp_processor_id (smp_processor_id.c:58)
> [    2.188547][   T17]  rcu_momentary_eqs (rcu/tree.c:362)
> [    2.188547][   T17]  check_preemption_disabled (smp_processor_id.c:47)
> [    2.188547][   T17]  rcu_do_batch (rcu/tree.c:2675 (discriminator 31))
> [    2.188547][   T17]  debug_smp_processor_id (smp_processor_id.c:58)
> [    2.188547][   T17]  ? rcu_momentary_eqs (linux/context_tracking.h:137)
> [    2.188547][   T17]  rcu_momentary_eqs (rcu/tree.c:362)
> [    2.188547][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.188547][   T17]  rcu_do_batch (rcu/tree.c:2675 (discriminator 31))
> [    2.188547][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.188547][   T17]  ? rcu_momentary_eqs (linux/context_tracking.h:137)
> [    2.188547][   T17]  nocb_cb_wait (rcu/tree_nocb.h:981)
> [    2.188547][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.188547][   T17]  ? rcu_do_batch (rcu/tree.c:2704)
> [    2.188547][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.188547][   T17]  rcu_nocb_cb_kthread (rcu/tree_nocb.h:1015 (discriminator 1))
> [    2.188547][   T17]  nocb_cb_wait (rcu/tree_nocb.h:981)
> [    2.188547][   T17]  ? nocb_cb_wait (linux/sched/signal.h:417)
> [    2.188547][   T17]  ? rcu_do_batch (rcu/tree.c:2704)
> [    2.188547][   T17]  kthread (kthread.c:436)
> [    2.188547][   T17]  rcu_nocb_cb_kthread (rcu/tree_nocb.h:1015 (discriminator 1))
> [    2.188547][   T17]  ? calculate_sigpending (linux/spinlock.h:413 signal.c:176)
> [    2.188547][   T17]  ? nocb_cb_wait (linux/sched/signal.h:417)
> [    2.188547][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.188547][   T17]  kthread (kthread.c:436)
> [    2.188547][   T17]  ret_from_fork (x86/kernel/process.c:158)
> [    2.188547][   T17]  ? calculate_sigpending (linux/spinlock.h:413 signal.c:176)
> [    2.188547][   T17]  ? exit_thread (x86/include/asm/bitops.h:202)
> [    2.188547][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.188547][   T17]  ? __kasan_check_read (kasan/shadow.c:31)
> [    2.188547][   T17]  ret_from_fork (x86/kernel/process.c:158)
> [    2.188547][   T17]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
> [    2.188547][   T17]  ? exit_thread (x86/include/asm/bitops.h:202)
> [    2.188547][   T17]  ? __switch_to_asm (x86/entry/entry_64.S:206)
> [    2.188547][   T17]  ? __kasan_check_read (kasan/shadow.c:31)
> [    2.188547][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.188547][   T17]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
> [    2.188547][   T17]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [    2.188547][   T17]  ? __switch_to_asm (x86/entry/entry_64.S:206)
> [    2.188547][   T17]  </TASK>
> [    2.188547][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.207684][    T1] Running RCU synchronous self tests
> [    2.188547][   T17]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [    2.205256][   T17] BUG: using smp_processor_id() in preemptible [00000000] code: rcuop/0/17
> [    2.188547][   T17]  </TASK>
> [    2.207684][    T1] Running RCU synchronous self tests
> [    2.205256][   T17] BUG: using smp_processor_id() in preemptible [00000000] code: rcuop/0/17
> [    2.248596][   T17] caller is debug_smp_processor_id (smp_processor_id.c:58)
> [    2.250756][   T17] CPU: 2 UID: 0 PID: 17 Comm: rcuop/0 Tainted: G                T   7.4.0-rc2-00199-g68dcfb0e34ee #1 PREEMPT
> [    2.250779][   T17] Tainted: [T]=RANDSTRUCT
> [    2.250756][   T17] CPU: 2 UID: 0 PID: 17 Comm: rcuop/0 Tainted: G                T   7.4.0-rc2-00199-g68dcfb0e34ee #1 PREEMPT
> [    2.250783][   T17] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    2.250779][   T17] Tainted: [T]=RANDSTRUCT
> [    2.250790][   T17] Call Trace:
> [    2.250783][   T17] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    2.250796][   T17]  <TASK>
> [    2.250790][   T17] Call Trace:
> [    2.250806][   T17]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
> [    2.250796][   T17]  <TASK>
> [    2.250833][   T17]  dump_stack (dump_stack.c:129)
> [    2.250806][   T17]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
> [    2.250844][   T17]  check_preemption_disabled (smp_processor_id.c:47)
> [    2.250833][   T17]  dump_stack (dump_stack.c:129)
> [    2.250864][   T17]  debug_smp_processor_id (smp_processor_id.c:58)
> [    2.250844][   T17]  check_preemption_disabled (smp_processor_id.c:47)
> [    2.250875][   T17]  rcu_momentary_eqs (linux/context_tracking.h:137 rcu/tree.c:366)
> [    2.250864][   T17]  debug_smp_processor_id (smp_processor_id.c:58)
> [    2.250895][   T17]  rcu_do_batch (rcu/tree.c:2675 (discriminator 31))
> [    2.250875][   T17]  rcu_momentary_eqs (linux/context_tracking.h:137 rcu/tree.c:366)
> [    2.250936][   T17]  ? rcu_momentary_eqs (linux/context_tracking.h:137)
> [    2.250895][   T17]  rcu_do_batch (rcu/tree.c:2675 (discriminator 31))
> [    2.250959][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.250936][   T17]  ? rcu_momentary_eqs (linux/context_tracking.h:137)
> [    2.250978][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.250959][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.250991][   T17]  nocb_cb_wait (rcu/tree_nocb.h:981)
> [    2.250978][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.251015][   T17]  ? rcu_do_batch (rcu/tree.c:2704)
> [    2.250991][   T17]  nocb_cb_wait (rcu/tree_nocb.h:981)
> [    2.251058][   T17]  rcu_nocb_cb_kthread (rcu/tree_nocb.h:1015 (discriminator 1))
> [    2.251015][   T17]  ? rcu_do_batch (rcu/tree.c:2704)
> [    2.251075][   T17]  ? nocb_cb_wait (linux/sched/signal.h:417)
> [    2.251058][   T17]  rcu_nocb_cb_kthread (rcu/tree_nocb.h:1015 (discriminator 1))
> [    2.251088][   T17]  kthread (kthread.c:436)
> [    2.251075][   T17]  ? nocb_cb_wait (linux/sched/signal.h:417)
> [    2.251101][   T17]  ? calculate_sigpending (linux/spinlock.h:413 signal.c:176)
> [    2.251088][   T17]  kthread (kthread.c:436)
> [    2.251115][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.251101][   T17]  ? calculate_sigpending (linux/spinlock.h:413 signal.c:176)
> [    2.251134][   T17]  ret_from_fork (x86/kernel/process.c:158)
> [    2.251115][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.251155][   T17]  ? exit_thread (x86/include/asm/bitops.h:202)
> [    2.251134][   T17]  ret_from_fork (x86/kernel/process.c:158)
> [    2.251164][   T17]  ? __kasan_check_read (kasan/shadow.c:31)
> [    2.251155][   T17]  ? exit_thread (x86/include/asm/bitops.h:202)
> [    2.251178][   T17]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
> [    2.251164][   T17]  ? __kasan_check_read (kasan/shadow.c:31)
> [    2.251191][   T17]  ? __switch_to_asm (x86/entry/entry_64.S:206)
> [    2.251178][   T17]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
> [    2.251205][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.251191][   T17]  ? __switch_to_asm (x86/entry/entry_64.S:206)
> [    2.251224][   T17]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [    2.251205][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.251272][   T17]  </TASK>
> [    2.251224][   T17]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [    2.252304][    T1] Running RCU synchronous self tests
> [    2.251272][   T17]  </TASK>
> [    2.252304][   T17] BUG: using smp_processor_id() in preemptible [00000000] code: rcuop/0/17
> [    2.252304][    T1] Running RCU synchronous self tests
> [    2.252304][   T17] BUG: using smp_processor_id() in preemptible [00000000] code: rcuop/0/17
> [    2.290563][   T17] caller is debug_smp_processor_id (smp_processor_id.c:58)
> [    2.291901][   T17] CPU: 2 UID: 0 PID: 17 Comm: rcuop/0 Tainted: G                T   7.4.0-rc2-00199-g68dcfb0e34ee #1 PREEMPT
> [    2.291914][   T17] Tainted: [T]=RANDSTRUCT
> [    2.291917][   T17] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    2.291921][   T17] Call Trace:
> [    2.291926][   T17]  <TASK>
> [    2.291933][   T17]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
> [    2.291948][   T17]  dump_stack (dump_stack.c:129)
> [    2.291956][   T17]  check_preemption_disabled (smp_processor_id.c:47)
> [    2.291968][   T17]  debug_smp_processor_id (smp_processor_id.c:58)
> [    2.291975][   T17]  rcu_momentary_eqs (rcu/tree.c:362)
> [    2.291989][   T17]  rcu_do_batch (rcu/tree.c:2675 (discriminator 31))
> [    2.292015][   T17]  ? rcu_momentary_eqs (linux/context_tracking.h:137)
> [    2.292028][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.292041][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.292049][   T17]  nocb_cb_wait (rcu/tree_nocb.h:981)
> [    2.292065][   T17]  ? rcu_do_batch (rcu/tree.c:2704)
> [    2.292095][   T17]  rcu_nocb_cb_kthread (rcu/tree_nocb.h:1015 (discriminator 1))
> [    2.292106][   T17]  ? nocb_cb_wait (linux/sched/signal.h:417)
> [    2.292115][   T17]  kthread (kthread.c:436)
> [    2.292125][   T17]  ? calculate_sigpending (linux/spinlock.h:413 signal.c:176)
> [    2.292134][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.292147][   T17]  ret_from_fork (x86/kernel/process.c:158)
> [    2.292162][   T17]  ? exit_thread (x86/include/asm/bitops.h:202)
> [    2.292169][   T17]  ? __kasan_check_read (kasan/shadow.c:31)
> [    2.292179][   T17]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
> [    2.292189][   T17]  ? __switch_to_asm (x86/entry/entry_64.S:206)
> [    2.292200][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.292213][   T17]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [    2.292245][   T17]  </TASK>
> [    2.292250][   T17] BUG: using smp_processor_id() in preemptible [00000000] code: rcuop/0/17
> [    2.337307][   T17] caller is debug_smp_processor_id (smp_processor_id.c:58)
> [    2.341941][   T17] CPU: 2 UID: 0 PID: 17 Comm: rcuop/0 Tainted: G                T   7.4.0-rc2-00199-g68dcfb0e34ee #1 PREEMPT
> [    2.341968][   T17] Tainted: [T]=RANDSTRUCT
> [    2.341972][   T17] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    2.341968][   T17] Tainted: [T]=RANDSTRUCT
> [    2.341978][   T17] Call Trace:
> [    2.341972][   T17] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    2.341984][   T17]  <TASK>
> [    2.341978][   T17] Call Trace:
> [    2.341992][   T17]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
> [    2.341984][   T17]  <TASK>
> [    2.342019][   T17]  dump_stack (dump_stack.c:129)
> [    2.341992][   T17]  dump_stack_lvl (dump_stack.c:94 dump_stack.c:120)
> [    2.342029][   T17]  check_preemption_disabled (smp_processor_id.c:47)
> [    2.342019][   T17]  dump_stack (dump_stack.c:129)
> [    2.342049][   T17]  debug_smp_processor_id (smp_processor_id.c:58)
> [    2.342029][   T17]  check_preemption_disabled (smp_processor_id.c:47)
> [    2.342060][   T17]  rcu_momentary_eqs (linux/context_tracking.h:137 rcu/tree.c:366)
> [    2.342049][   T17]  debug_smp_processor_id (smp_processor_id.c:58)
> [    2.342079][   T17]  rcu_do_batch (rcu/tree.c:2675 (discriminator 31))
> [    2.342060][   T17]  rcu_momentary_eqs (linux/context_tracking.h:137 rcu/tree.c:366)
> [    2.342115][   T17]  ? rcu_momentary_eqs (linux/context_tracking.h:137)
> [    2.342079][   T17]  rcu_do_batch (rcu/tree.c:2675 (discriminator 31))
> [    2.342134][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.342115][   T17]  ? rcu_momentary_eqs (linux/context_tracking.h:137)
> [    2.342152][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.342134][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.342164][   T17]  nocb_cb_wait (rcu/tree_nocb.h:981)
> [    2.342152][   T17]  ? nocb_cb_wait (linux/bottom_half.h:20 rcu/tree_nocb.h:980)
> [    2.342187][   T17]  ? rcu_do_batch (rcu/tree.c:2704)
> [    2.342164][   T17]  nocb_cb_wait (rcu/tree_nocb.h:981)
> [    2.342229][   T17]  rcu_nocb_cb_kthread (rcu/tree_nocb.h:1015 (discriminator 1))
> [    2.342187][   T17]  ? rcu_do_batch (rcu/tree.c:2704)
> [    2.342245][   T17]  ? nocb_cb_wait (linux/sched/signal.h:417)
> [    2.342229][   T17]  rcu_nocb_cb_kthread (rcu/tree_nocb.h:1015 (discriminator 1))
> [    2.342258][   T17]  kthread (kthread.c:436)
> [    2.342245][   T17]  ? nocb_cb_wait (linux/sched/signal.h:417)
> [    2.342271][   T17]  ? calculate_sigpending (linux/spinlock.h:413 signal.c:176)
> [    2.342258][   T17]  kthread (kthread.c:436)
> [    2.342284][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.342271][   T17]  ? calculate_sigpending (linux/spinlock.h:413 signal.c:176)
> [    2.342303][   T17]  ret_from_fork (x86/kernel/process.c:158)
> [    2.342284][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.342322][   T17]  ? exit_thread (x86/include/asm/bitops.h:202)
> [    2.342303][   T17]  ret_from_fork (x86/kernel/process.c:158)
> [    2.342331][   T17]  ? __kasan_check_read (kasan/shadow.c:31)
> [    2.342322][   T17]  ? exit_thread (x86/include/asm/bitops.h:202)
> [    2.342344][   T17]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
> [    2.342331][   T17]  ? __kasan_check_read (kasan/shadow.c:31)
> [    2.342358][   T17]  ? __switch_to_asm (x86/entry/entry_64.S:206)
> [    2.342344][   T17]  ? __switch_to (x86/kernel/process_64.c:403 x86/kernel/process_64.c:663)
> [    2.342372][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.342358][   T17]  ? __switch_to_asm (x86/entry/entry_64.S:206)
> [    2.342390][   T17]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [    2.342372][   T17]  ? kthread_affine_node (linux/list.h:175)
> [    2.342437][   T17]  </TASK>
> [    2.342390][   T17]  ret_from_fork_asm (x86/entry/entry_64.S:245)
> [    2.349200][    T1] Running RCU Tasks wait API self tests
> [    2.342437][   T17]  </TASK>
> 
> 
> The kernel config and materials to reproduce are available at:
> https://download.01.org/0day-ci/archive/20261130/202611300226.2ae6e68a-lkp@intel.com
> 
> 
> --
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki
> 
> 
> 
