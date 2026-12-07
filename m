Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627135;
	b=SgwlbCFEcDES1+4w6s7p5QR0cKYTNiKiF1TtaKPw/wHukXT/Qpvuui7nc0c4c80vplY9
	 P6bDb1VewIg5BmbqOCYkAILY9K6rc3snH/kisCEfb1xj9/d6+jeYtlg7ee02zRgLZaq2I
	 kq9im0ZMiUNq3xCdSLHH5fsqtE9hxXxPwsqcMGEoA/ip2MXkN8GcVPFYDlo5XSeWk+pDs
	 A5w33sYJzWEZWA9IqBDmqORmiNVrVdFtDOAxJdh5GoLMwTVXHpAr3SyerxwTWlLdKGt8/
	 Q4C3EMt74zCspaSHygbq0OybJGCPGHNza9Z3TR37S4P7j1V2y1yOmezI081LhA5Mwaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627135;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=wIJUe+/20iAOjMAuT/eG/xOmT3kgTVwTDUNJywoaC2Q=;
	b=JWOgSx8EoBB5wu8VGhmun89z0rhzNAaJE23pTJCFW0DqJM4I6DqJWORrD3KesgNNskAq
	 9D74VgooXCioC6jN2OT2Q+UcRpkCxqgup4NdPNeSPYT2jGf4pGNyCyx0EodWZvLME93Jd
	 zcM6aA6feVvXaibqCF18scxKg8CK+cgnMiO6C1fUCuMAyFdd2aTkYuNV9f0EPYvYK8LzA
	 WOreWt9F9Xd//4pEKvKPPXRNbmREq+VXDbH7Lm+Z3t2udb1h0ptE+HtyzkY5g5PSXuBUm
	 jhGo7mVSxOp7s8Vry4WZ6O+XnxbNCtS1haDcTzcpOrEKFxeXA+y18qf/2hu/GlwyK4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=eaRHBZOd;
	arc=none smtp.remote-ip=91.218.175.62
Received: from mta0.migadu.com (out-62.mta0.migadu.com [91.218.175.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18743606A31F
	for <rcu@vger.kernel.org>; Mon,  7 Dec 2026 07:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18743606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=eaRHBZOd
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AVrF07hMi7xCq6y9erwdGBhxJ+hhk/S0stQsz7fue7Y=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796627132; v=1; x=1797231932;
 b=eaRHBZOd9VCQsvLfUtUzNxaOtSblvE+q8IN7l1JqQKHR67V5UUeqEfbZYuDpkkTscVoSKtBu
 WHpqvHeBX2SooQ+87SGSBrB8Zh8zoC+HEn4wBQkMWCMYWOjECpuTQgHV8HY7awHI150MQx7thmV
 1APY0As1mm9S01nGqgZgMQokEraS4yVsj+NdvO63/g1T/hc/XgC9jI38JhKAW+OJ7k7U1bV+n43
 P+vMgPIpDHtxGTXQY9qRpBrZJpvjw+P+Wi9HT340euLmK2O3Z3xmj1+qEJs5cFAHepgJJr7hagb
 RTez7jezh3YiiF3betDGMNVi7lwosUohC4wiJE6hTVQEQ==
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 22d7992c8158b8be;
	Mon, 07 Dec 2026 07:05:29 +0000
X-Mizu-Trace-ID: 22d7992c8158b8be
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 15:05:18 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Bruce Song <xiongwei.song@linux.dev>
Cc: Boqun Feng <boqun@kernel.org>, alexs@kernel.org, si.yanteng@linux.dev,
	dzm91@hust.edu.cn, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, paulmck@kernel.org,
	linux-doc@vger.kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] docs/zh_CN: Add RCU/whatisRCU.rst Chinese
 translation
Message-ID: <axZaronCRlHyYms3@wyuan.org>
References: <20261126132802.6627-1-xiongwei.song@linux.dev>
 <20261126132802.6627-3-xiongwei.song@linux.dev>
 <axL7XucP1RB7eOAR@tardis.local>
 <f604be9c-829c-403c-a6de-53bbbf4a7da4@linux.dev>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <f604be9c-829c-403c-a6de-53bbbf4a7da4@linux.dev>

On Mon, Dec 07, 2026 at 01:29:43PM +0800, Bruce Song wrote:
> 
> 
> On 12/5/2026 1:41 AM, Boqun Feng wrote:
> > On Thu, Nov 26, 2026 at 09:28:01PM +0800, xiongwei.song@linux.dev wrote:
> > > From: Xiongwei Song <xiongwei.song@linux.dev>
> > > 
> > > Translate .../RCU/whatisRCU.rst into Chinese.
> > > 
> > > Update the translation through commit b3eb16109ae1
> > > ("doc: Update stallwarn.rst based on RCU Tasks Trace as SRCU")
> > > 
> > > Signed-off-by: Xiongwei Song <xiongwei.song@linux.dev>
> > 
> > Thanks for the patch! A few comments below
> > 
> > [...]
> > 
> > > +synchronize_rcu()
> > > +^^^^^^^^^^^^^^^^^
> > > +	void synchronize_rcu(void);
> > > +
> > > +	这个时间原语标记了更新者代码的结束和回收者代码的开始。它通过阻塞
> > > +	直到所有之前存在的RCU读端临界区在所有的CPU上都已完成来实现这个功
> > > +	能。需要注意的是synchronize_rcu()不需要等待任何后续的RCU读端临界
> > > +	区执行完成。例如，考虑下面事件序列::
> > > +
> > > +	         CPU 0                  CPU 1                 CPU 2
> > > +	     ----------------- ------------------------- ---------------
> > > +	 1.  rcu_read_lock()
> > > +	 2.                    enters synchronize_rcu()
> > > +	 3.                                               rcu_read_lock()
> > > +	 4.  rcu_read_unlock()
> > > +	 5.                     exits synchronize_rcu()
> > > +	 6.                                              rcu_read_unlock()
> > > +
> > > +	再重复一次，synchronize_rcu()只等待正在执行的RCU读端临界区完成，
> > > +	不一定会等待任何再synchronize_rcu()被调用之后的临界区。
> > > +
> > > +	当然，在最后一个之前存在的RCU读端临界区执行完成后，synchronize_rcu()
> > > +	不需要**立即**返回。首先，可能会出现调度延迟。其次，为了改进效率
> > > +	很多RCU实现批量处理请求，这可以导致synchronize_rcu()进一步延迟。
> > > +
> > > +	由于synchronize_rcu()是需要知道读者执行完成了的API，所以它的实现
> > > +	是RCU的关键。为了使RCU在除了读密集场景之外的场景是有用的，
> > > +	synchronize_rcu()的开销必须非常小。
> > > +
> > > +	API call_rcu()是synchronize_rcu()的异步回调形式，会在以后的章节用
> > > +	更多的细节描述。它注册一个函数和参数，在所有正在执行的RCU读端临界
> > > +	区完成以后调用，而不是进行阻塞。这个变种在不允许阻塞或者更新端性
> > > +	能极其重要的情况下非常有用。
> > > +
> > > +	然而，不应该轻易地使用call_rcu()，因为synchronize_rcu()通常使代码
> > 
> > 轻易 -> 随意
> 
> Pesonally, I think 轻易 is better here because "lightly" in this
> circumstance basically means "轻率地，随便地，不慎重地", while 随意doesn't
> have this meaning. Could you please share some detials of why you think 随意
> is proper?

Although I feel like there's no *that* much difference between these
two, I think 轻易/轻率 is slightly better, if have to choose.

I read "should not be used lightly" as advice to think carefully before
choosing call_rcu(), especially given the point about update-rate
limiting in the next sentence.

> > > +	更简洁。另外，synchronize_rcu()有一个非常好的特性，如果宽限期被延
> > > +	迟了，它可以自动限制更新速率。这个特性使系统在面对拒绝服务攻击的
> > > +	时候有很好的 恢复力。使用call_rcu()的代码为了获取同样效果的恢复力，
> > > +	应该也限制更新速率。可以查看checklist.rst以了解限制更新速率的方法。
> > > +
> > > +rcu_assign_pointer()
> > > +^^^^^^^^^^^^^^^^^^^^
> > > +	void rcu_assign_pointer(p, typeof(p) v);
> > > +
> > > +	是的，rcu_assign_pointer()**是**一个宏，不过，如果能以这种方式声明
> > > +	函数会很酷。（已经有一些添加重载函数到C语言中的讨论，谁知道会怎样
> > > +	呢？）
> > > +
> > > +	更新者使用这个空间宏给RCU保护的指针赋一个新的值，这是为了使更新者
> > > +	和读者可以安全的通信有关值的更改。这是一个空间宏（相对时间而言）。
> > > +	它不求右值，但是它提供一个指定的编译或者CPU架构所要求的任何编译器
> > > +	指令和内存屏障指令。它的序列特性是一个存储-发布操作，也就是在发布
> > > +	这个指针到那个数据结构的存储操作之前，任何被用于初始化这个数据结
> > > +	构的加载和存储操作都是排好顺序的。
> > > +
> > > +	也许同样重要的是，rcu_assign_pointer()用于记录（1）哪一个指针被RCU
> > > +	保护和（2）一个给定的数据结构可以被其他CPU访问的时间点。尽管说了这
> > > +	么多，rcu_assign_pointer()大多数情况下通过_rcu关键字修饰的链表操作
> > > +	原语被间接使用，比如list_add_rcu()。
> > > +
> > > +rcu_dereference()
> > > +^^^^^^^^^^^^^^^^^
> > > +	typeof(p) rcu_dereference(p);
> > > +
> > > +	就像rcu_assign_pointer()，rcu_dereference()必须被实现为一个宏。
> > > +
> > > +	读者使用这个空间rcu_dereference()宏获取一个RCU保护的指针，它返回一
> > > +	个可以被安全解引用地值。注意rcu_dereference()宏不解引用这个指针，
> > > +	而是它保护对指针以后的解引用。它也为指定的CPU架构执行任何需要的内
> > > +	存屏障指令。当前，只有Alpha架构需要在rcu_dereference()内部执行内存
> > > +	屏障。在其他CPU架构中，它编译为易失性加载操作。然而，没有主流的C编
> > 
> > Instead of translating it, I would prefer keeping the English word
> > "volatile" here, mainly because it's a C key word and the concept is
> > better expressed in the formal of the key word instead of a translation.
> > Make sense?
> 
> Ok, I will keep the English word.

Agreed.

> > > +	译器遵守地址依赖，所以rcu_dereference()使用volatile转换，结合
> > > +	rcu_dereference.rst中所列出的代码准则，阻止当前的编译器打乱这些依赖。
> > > +
> > > +	通常的编码做法是使用rcu_dereference()拷贝一个RCU保护的指针到一个本
> > > +	地变量，然后解引用这个本地变量，如下所示::
> > > +
> > > +		p = rcu_dereference(head.next);
> > > +		return p->data;
> > > +
> > > +	然而，这个场景中，有人可能很轻易的把这两个步骤结合到下面的表达式中::
> > > +
> > > +		return rcu_dereference(head.next)->data;
> > > +
> > > +	如果你正在获取一个RCU保护的数据结构中的多个成员，使用本地变量会更好。
> > > +	重复调用rcu_dereference()看起来不怎么好看，如果有更新发生，不保证在
> > > +	一个读端临界区中会返回同样的指针，以及在Alpha架构CPU上带来不必要的
> > > +	开销。
> > > +
> > > +	注意，rcu_dereference()宏返回的值只在当前RCU读端临界区的范围内有效 [1]_。
> > > +	例如，下面的用法是不合法的::
> > > +
> > > +		rcu_read_lock();
> > > +		p = rcu_dereference(head.next);
> > > +		rcu_read_unlock();
> > > +		x = p->address; /* BUG!!! */
> > > +		rcu_read_lock();
> > > +		y = p->data;	/* BUG!!! */
> > > +		rcu_read_unlock();
> > > +
> > > +	持有一个引用从一个RCU读端临界区到另一个是非法的，就像持有一个引用从
> > > +	一个基于锁的临界区到另一个临界区一样。相似地，在临界区外使用在临界区
> > > +	内获取的引用也是非法的，就像在正常的基于锁的临界区这么做是非法的一样。
> > > +
> > > +	和rcu_assign_pointer()一样，rcu_dereference()一个重要的功能是记录哪
> > > +	些指针是被RCU保护的，特别是标记一个可能随时发生变化的指针，包括调用
> > > +	rcu_dereference()后立即发生改变的情况。并且，像rcu_assign_pointer()
> > > +	一样，通常不直接调用rcu_dereference()，而是通过关键字_rcu修饰的链表
> > > +	操作原语调用，例如，list_for_each_entry_rcu() [2]_。
> > > +
> > > +..	[1] 变种rcu_dereference_protected()可以被用于RCU读端临界区外面，只
> > > +	要被更新端代码获取的锁保护就可以。这个变种避免了锁依赖警告，这种警
> > > +	告当调用rcu_dereference()却没有rcu_read_lock()保护的时候会发生。使
> > > +	用rcu_dereference_protected()也有一个优势，它允许使用rcu_dereference()
> > > +	所禁止的 编译器优化。rcu_dereference_protected()变种接收一个锁依赖
> > > +	表达式，用于指出调用者必须获取哪些锁。如果没有提供所指示的保护，锁
> > > +	依赖会发出警告。查看Design/Requirements/Requirements.rst和API的代码
> > > +	注释以获取更多的细节和使用样例。
> > > +
> > > +..	[2] 如果更新端代码和RCU读者都使用list_for_each_entry_rcu()实例，那
> > > +	么可以在参数列表中添加额外的锁依赖表达式。例如，提供一个附加的
> > > +	“lock_is_held(&mylock)”参数，RCU锁依赖代码只会在这个实例在RCU读端临
> > > +	界区之外调用，并且没有mylock的保护下发出警告。
> > > +
> > > +下面的图表展示了每个API怎样在读者、更新者以及回收者之间通信。
> > > +::
> > > +
> > > +
> > > +	    rcu_assign_pointer()
> > > +	                            +--------+
> > > +	    +---------------------->| reader |---------+
> > > +	    |                       +--------+         |
> > > +	    |                           |              |
> > > +	    |                           |              | Protect:
> > > +	    |                           |              | rcu_read_lock()
> > > +	    |                           |              | rcu_read_unlock()
> > > +	    |        rcu_dereference()  |              |
> > > +	    +---------+                 |              |
> > > +	    | updater |<----------------+              |
> > > +	    +---------+                                V
> > > +	    |                                    +-----------+
> > > +	    +----------------------------------->| reclaimer |
> > > +	                                         +-----------+
> > > +	      Defer:
> > > +	      synchronize_rcu() & call_rcu()
> > > +
> > > +
> > > +RCU基础设施观察rcu_read_lock()、rcu_read_unlock()、synchronize_rcu()和
> > > +call_rcu()调用的时间序列，这是为了决定（1）什么时候synchronize_rcu()调
> > > +用可以返回到它的调用者（2）什么时候call_rcu()所传递的回调可以被调用。
> > > +RCU基础设施高效的实现大量的使用了批处理以分摊开销到对应API的多次调用中。
> > > +rcu_assign_pointer()和rcu_dereference()调用通过对上面讨论的RCU保护的指
> > > +针存储和加载传递空间变化。
> > > +
> > > +在Linux内核中至少有3中RCU使用模式。上面的图示展示了最常用的一种。在更新
> > > +端，rcu_assign_pointer()、synchronize_rcu()和call_rcu()原语的使用对3中
> > > +模式来说是一样的。然而对于数据保护（在读端），使用的原语取决于使用模式：
> > > +
> > > +a.	rcu_read_lock() / rcu_read_unlock()
> > > +	rcu_dereference()
> > > +
> > > +b.	rcu_read_lock_bh() / rcu_read_unlock_bh()
> > > +	local_bh_disable() / local_bh_enable()
> > > +	rcu_dereference_bh()
> > > +
> > > +c.	rcu_read_lock_sched() / rcu_read_unlock_sched()
> > > +	preempt_disable() / preempt_enable()
> > > +	local_irq_save() / local_irq_restore()
> > > +	硬中断入口 / 硬中断出口
> > > +	NMI入口 / NMI出口
> > > +	rcu_dereference_sched()
> > > +
> > > +这三种模式使用场景如下：
> > > +
> > > +a.	RCU应用于通常的数据结构。
> > > +
> > > +b.	RCU应用于可能遭受远程拒绝服务攻击的网络数据结构。
> > > +
> > > +c.	RCU应用于调度器和中断/NMI-处理程序任务。
> > > +
> > > +再一次强调，大多数使用场景会是(a)。(b)和(c)对专门的使用场景来说很重要，
> > > +但相对没那么常用。SRCU、RCU-任务、RCU-任务-粗鲁以及RCU-任务-跟踪在它们
> > 
> > Again, I would prefer not translating "任务", "粗鲁" and "跟踪" but keep
> > their English form.
> 
> I will keep the Enlgish form. To be honest, I was not sure which form was
> better.

Agreed.

By the way, please remove the following part below while at it, see
commit 644fa4ac4115 ("docs/zh_CN: remove Translator field in header
template") as per guidance from Jon Corbet.

| +:翻译:
| +
| + 宋雄微 Xiongwei Song <xiongwei.song@linux.dev>
| +
| +:校译:

And it seems that Sashiko has a few comments. Although I only took a
quick look, it doesn't seem to be any major issue. So maybe we could
just ignore..

https://sashiko.dev/#/patchset/20261126132802.6627-1-xiongwei.song%40linux.dev

Thanks.
