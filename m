Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259436;
	b=1Gkr6Au/R4dkvioCc8oDu/lzNXpe43Bj8+Y6TmJctUnozQdLAv7yPREceockXAeU2yv8
	 yd9fYkaioduFtaJJ11+7oxf/4bu3I7iEAoOm2xzZT0TcxV7rxjLfJyLKGuSGO2WHFlM66
	 PHxLEk8GWBbnxcjqYYZ+rwdwYUO3E4fLekzGGGq/HWnTYFVVrxxFawyMEiH2SvF6NyWav
	 +ElADBQjDogHxjqrAYWZTnGNNo4NFp8vPAZZ18XR8ancCdIg29mnpGfsZtvFKxMPURxJ0
	 XxTkMhQ5/VNlOnL5729o/RthteVE5VwLaPsCsXF1mqUSjfQ/igY4FtqSBrsg5HyCH4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259436;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=YoHBgX9UGsRhImtchFu8S4UQMbvDuGRmlH/S3gKDRb4=;
	b=T0yU839MCxCKGQy7c/Kf1Z1PnBofnyd8TJg3ryYc6brtprKPdiI1m5XvBYbA1yn0PDnO
	 AwRdJunK33Us5Yns21kmvrK4SaOiD6lfYRQIgHVW7viu6fPIIFlq/Dp7eUVVLWUTDqinC
	 BPPE/8C9YjAveOSAVkFA+gV9LuSJrqWpZ4YlS2Cx2uzLrfPSIc1Gt8SxIylHfWNT8Yal2
	 n8rJ54ztYi9mIGvEtezc/jRpwyoCtAEfdnZV8ef6W/GCyXUVnl29ApZUuyEytJ8OCZr8r
	 FIcmbHL6FKGG7Hrxui6xrfbESBf0TgP6HQM44nPGD4hb6I+QcsYtrnBZ95g59BlagVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=eyKz+hAO;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECEC606A327;
	Mon, 14 Dec 2026 14:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ECEC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=eyKz+hAO
Received: from omf10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 93CE41C23C1;
	Mon, 14 Dec 2026 14:43:51 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf10.hostedemail.com (Postfix) with ESMTPA id D8BD33D;
	Mon, 14 Dec 2026 14:43:46 +0000 (UTC)
Date: Mon, 14 Dec 2026 09:43:45 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Cc: "Josh Poimboeuf" <jpoimboe@kernel.org>, "Peter Zijlstra"
 <peterz@infradead.org>, "Paul E . McKenney" <paulmck@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>, "Frederic Weisbecker"
 <frederic@kernel.org>, "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>, "Josh Triplett"
 <josh@joshtriplett.org>, "Boqun Feng" <boqun@kernel.org>, "Uladzislau
 Rezki" <urezki@gmail.com>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Lai Jiangshan" <jiangshanlai@gmail.com>,
 "Zqiang" <qiang.zhang@linux.dev>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>,
 <linux-kernel@vger.kernel.org>, <rcu@vger.kernel.org>
Subject: Re: [PATCH v3] x86/unwind/orc: Avoid tracing the per-frame RCU read
 lock
Message-ID: <20261214094345.3cbc2a52@gandalf.local.home>
In-Reply-To: <8f79e79a-f805-4889-9331-1697b70b19d7@bytedance.com>
References: <20261211061622.4912-1-zhaogongyi@bytedance.com>
	<20261211115428.4057c5a7@gandalf.local.home>
	<8f79e79a-f805-4889-9331-1697b70b19d7@bytedance.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: D8BD33D
X-Stat-Signature: 6d8frkc9hgrtp5xw9qb56om3g6i74r9f
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18XT4XK7PmHJ9Hp75+zEoQe37KJlS0GnHE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=YoHBgX9UGsRhImtchFu8S4UQMbvDuGRmlH/S3gKDRb4=; b=eyKz+hAOpVEdBY3fw5yLlZrKMHRTOtOLPLkueZWunkk75VSb87ErN6uKoeqSOYPdfEA2kfNyq7yw/bQWo2bJAIHejsw3YQf9F9YKJi3nnTxRj4+GHnb3WJZY795cErzd0UgoUpzXBCAiPmYsNazrE307kVHpljsF3fzOvd/cAHM=
X-HE-Tag: 1797259426-872933
X-HE-Meta: U2FsdGVkX187aQYmB8KjGX88G5QF8SXsxq5WrZvV34cE8Vd2WeKdoFasQ4ytbmCyJ+yPtNU2UwVFN3HAxOd+KnJ4x+eV//fBEo0BUhtZ0Ujs2o5m1J1eAmWPkUZ29m3Y6Dqk6FiRWjPyIwMQ4YekMh3joh52gbEDCebTB/FOsqAG8Ar+5AbZ3LmrVmS+Pr/fag8ppn0cVwm2ETjvJQi8RKdhiPm28kmiHYsKOiZ0taw7FBCaegq9FamXGkyO7lhQC3pCgQeG8jOmvQS8lSn7+j7LGvl6vZnTZcKDYq8ABVpfaLctsBMuw9HxBxMNffvzBCVTbJQLzO6sDFvNzfib5xzmzu4PDjLG

On Mon, 14 Dec 2026 19:40:42 +0800
"Zhao Gongyi" <zhaogongyi@bytedance.com> wrote:

> Hi Steve,
> 
> On 12/12/26 12:54 AM, Steven Rostedt wrote:
> > Is this really a fixes? What is actually broken here but some redundant
> > info.  
> 
> The problem is the cost of repeatedly walking the stack.
> 
> With lockdep enabled and perf collecting callchains for 
> lock:lock_acquire, each frame of an ORC walk can trigger another stack 
> walk. Perf's recursion guard limits the nesting depth, but once the 
> inner walk completes, the next frame of the outer walk can trigger 
> another one.
> 
> An NMI backtrace from a stalled CPU showed perf re-entering the unwinder 
> while KASAN was saving a stack trace.
> 
> With the same workload in QEMU, I observed RCU stalls in 22 out of 50 
> runs on the baseline and none in 50 runs with this patch.
> 
> I added the Fixes tag because 14daa3bca217 replaced preempt_disable() 
> with guard(rcu)() in unwind_next_frame(), introducing the lock 
> tracepoint on this path.
> 
> I should have made the connection to the stalls clearer in the 
> changelog. I'll do that in v4.

Yes, that would have been helpful.

> 
> 
> > The above looks like an AI slop comment. Do we really need to discuss perf here?  
> 
> No. I'll keep the original comment about module unloading and leave the 
> perf details in the changelog.

Thanks.

> 
> > The above sounds a bit implementation specific. rcu_lock_map is an RCU
> > internal element, why expose it in the comment of how to use RCU?  
> 
> Agreed. I'll drop the references to rcu_lock_map and the specific 
> tracepoints, and describe the usage constraints in terms of what the 
> caller can rely on.

Sounds good.

-- Steve

