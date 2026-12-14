Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248476;
	b=06W7OGLLwisfqylCMs2YTN6OE7J2Mk9Yo4lWOf2IOVr/b6HL2N7JYdCiguWQ8dcgj4R5
	 rKA6Lx2q7rnslIm2XNXZq2V92RonrjW2J82cInR0PqNjy2ydEGNVXjV2h+9tJfVHAOzV8
	 iFSew1GuP3pEioRQWbTASOecJG0za71+UugaQkyANGyL7P8xlIOUmF9aG13K7keAoIYi/
	 55uSnq0L6XAGezcehQpMAsmIvyd/GRNiUuwndMor+iyRFuQ5eWhPiUABIDdH/CZX0GPxL
	 HuJDh7+m9nAv22GRSNk/FNMHJdpT/8asYREviyfCTSMDOBYtZa0+NI2sLE1GT1F3ezg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248476;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:References:To:From:
	 Subject:Mime-Version:Date:Content-Type:In-Reply-To:
	 Content-Transfer-Encoding:User-Agent:Cc:Message-Id:X-Original-From;
	bh=4sl7YKbw2jGwlNYjQIESaNc2w45BNkyHIpbyYGQbnGw=;
	b=DcOPiAK0KDaI+YYDp2rW2Qv8WJYek5EPYpk9AQftwJEUj5fRTnHvxKj88yuUhBzZyWl1
	 BJuM0+DNcStLDnzfaBUae2xjDNWJYWB1ZC7B58wC4fZ7SccMpLorokPTfA4S/gIC0cRAB
	 XRjkXjRc6dsyrgFtvkv09UntyJhO4dPXGUB9e67ImxtuVENmQ9boWhfzMsdlek7kptJO8
	 Kn37Pq2x4UUmApVH56+rRtg4x1AV0govKDSwS9smgyYmhJKVjAf+Ctp4Iq7UZalztkaz2
	 iOKEqs4INAZ27ySJAInlH9ChaTngvXU/sC0BxQliemCJGAY+0xc0CNK/rCJ5PgGCRng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WTsPfUSO;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62803606A31D
	for <rcu@vger.kernel.org>; Mon, 14 Dec 2026 11:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62803606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WTsPfUSO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797248470; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=4sl7YKbw2jGwlNYjQIESaNc2w45BNkyHIpbyYGQbnGw=;
 b=WTsPfUSOTSamYj69lzjDePzJ2rgJGl9BYgG7W3Yr+GU7Zl9G6iP8rvqWOg2/ZWYVRq/kxy
 IIY+J4zh9bFHDa8b7CyGU8ce9Vlfb+IlI8A2iUbzgohjFEASE/UJcV2TGCtRnamMS1xgPx
 OcaZmbkHFCQeC7Y5NtMRjm5siKyy9ZdkcC0To1vPlDKj7e0MESfkDvRix+RSOGqtGdy6ft
 rHx7IX9VU18eSwUzxjhMRh+eWVG8nCbM6AqNnWTmtWE47awAOnhNabDeaDueLLgV47fLE/
 jCTI1pmJjPT1ahhb+ot0W4Jmlux4oNGPXemJoyqYICqlT5B20o95krLuR1c5tw==
X-Lms-Return-Path: <lba+26b1fd5d4+610bff+vger.kernel.org+zhaogongyi@bytedance.com>
References: <20261211061622.4912-1-zhaogongyi@bytedance.com> <20261211115428.4057c5a7@gandalf.local.home>
To: "Steven Rostedt" <rostedt@goodmis.org>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Subject: Re: [PATCH v3] x86/unwind/orc: Avoid tracing the per-frame RCU read lock
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Date: Mon, 14 Dec 2026 19:40:42 +0800
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <20261211115428.4057c5a7@gandalf.local.home>
Content-Transfer-Encoding: 7bit
User-Agent: Mozilla Thunderbird
Cc: "Josh Poimboeuf" <jpoimboe@kernel.org>, 
	"Peter Zijlstra" <peterz@infradead.org>, 
	"Paul E . McKenney" <paulmck@kernel.org>, 
	"Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, 
	"Borislav Petkov" <bp@alien8.de>, 
	"Dave Hansen" <dave.hansen@linux.intel.com>, <x86@kernel.org>, 
	"H. Peter Anvin" <hpa@zytor.com>, 
	"Frederic Weisbecker" <frederic@kernel.org>, 
	"Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>, 
	"Joel Fernandes" <joelagnelf@nvidia.com>, 
	"Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun@kernel.org>, 
	"Uladzislau Rezki" <urezki@gmail.com>, 
	"Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, 
	"Lai Jiangshan" <jiangshanlai@gmail.com>, 
	"Zqiang" <qiang.zhang@linux.dev>, "Petr Pavlu" <petr.pavlu@suse.com>, 
	"Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, 
	<linux-kernel@vger.kernel.org>, <rcu@vger.kernel.org>
Message-Id: <8f79e79a-f805-4889-9331-1697b70b19d7@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>

Hi Steve,

On 12/12/26 12:54 AM, Steven Rostedt wrote:
> Is this really a fixes? What is actually broken here but some redundant
> info.

The problem is the cost of repeatedly walking the stack.

With lockdep enabled and perf collecting callchains for 
lock:lock_acquire, each frame of an ORC walk can trigger another stack 
walk. Perf's recursion guard limits the nesting depth, but once the 
inner walk completes, the next frame of the outer walk can trigger 
another one.

An NMI backtrace from a stalled CPU showed perf re-entering the unwinder 
while KASAN was saving a stack trace.

With the same workload in QEMU, I observed RCU stalls in 22 out of 50 
runs on the baseline and none in 50 runs with this patch.

I added the Fixes tag because 14daa3bca217 replaced preempt_disable() 
with guard(rcu)() in unwind_next_frame(), introducing the lock 
tracepoint on this path.

I should have made the connection to the stalls clearer in the 
changelog. I'll do that in v4.


> The above looks like an AI slop comment. Do we really need to discuss perf here?

No. I'll keep the original comment about module unloading and leave the 
perf details in the changelog.

> The above sounds a bit implementation specific. rcu_lock_map is an RCU
> internal element, why expose it in the comment of how to use RCU?

Agreed. I'll drop the references to rcu_lock_map and the specific 
tracepoints, and describe the usage constraints in terms of what the 
caller can rely on.

Thanks,
Gongyi
