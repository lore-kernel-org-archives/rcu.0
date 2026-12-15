Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342429;
	b=Q9gxE7E1Rj6V/73VOFo5ZmRkg1qHAwl2IFFLBrkayER6H/7Scm5XVv6YMeoNKXmmEoSi
	 nOebmsO0iO5g0Wep9A9ZMsPI6dMe8aCYXZ3TEpURF8z8oplTNxU3AVj5XXsuIur8eu8RZ
	 gARyWdptNvmpojLwuD5rFJOeIWFgM9bvVyFtuSulQM8gS05qzNJPLcPKVNjxYe8KvYiuF
	 svU7o7WjO977bBLMtqJazA1dYCo3G0ydvCwIFzmZMEcTYZ4jCzPCh5CaQ51ifzCR6h3k/
	 Rj/7cJLFkUDjs+mvOlSTfW1n4Qq8gHHXJTVm4C71+GUgG8PHGwmqzr9PQfu3B2JuB4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342429;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=BomARGDrlmQT2zoFkSmFvDXJEU8WCm8C9eiDNXKz/pE=;
	b=vYxqT4UXq+fZqHMDPmyMvCwDHhtDMsyMqBR7RU4L/TnE4D4Pzjgntjsi/3jCThCD/MBj
	 VOA3e5P4mH9Uk+kYbFci4XV9c4/5015+sJy3US4YmOQKO8qGYioy/Q1z1MQp6PlDD5KEN
	 z5LBDIvLHZe4hYKdswKC2ei75an6K+Z1Y4IFCIhr/6+aoaX5gtfLApeibetvxVYNmc3+c
	 yyRxLYgkElfyOCAwZPJK7IT5hsxxbjbDQ+jm54AdQhrtBruWQLQKghubxYxNmGPpzfa+K
	 qgwi3OK0J+iBUcZbREefr/nvONZRTR9Wikt0NVVN6VjLuQm+6fRbywzZWJm1pgp5kpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=hn32VENW;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D97C606A31D;
	Tue, 15 Dec 2026 13:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D97C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=hn32VENW
Received: from omf07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1D0BC406E2;
	Tue, 15 Dec 2026 13:47:06 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf07.hostedemail.com (Postfix) with ESMTPA id 182612002C;
	Tue, 15 Dec 2026 13:46:44 +0000 (UTC)
Date: Tue, 15 Dec 2026 08:46:34 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, live-patching@vger.kernel.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, x86@kernel.org, Juergen Gross <jgross@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 bpf@vger.kernel.org, "Paul E. McKenney" <paulmck@kernel.org>, Frederic
 Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, Tejun Heo
 <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon
 <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, linux-arm-kernel@lists.infradead.org, Madhavan
 Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>,
 Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>,
 linuxppc-dev@lists.ozlabs.org, Huacai Chen <chenhuacai@kernel.org>, WANG
 Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, Russell King
 <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>,
 Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, Arnd Bergmann
 <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org,
 Michal Simek <monstr@monstr.eu>, "James E.J. Bottomley"
 <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>,
 linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, Chris Zankel
 <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, David Hildenbrand
 <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, Anup
 Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
Message-ID: <20261215084634.72e03a5d@gandalf.local.home>
In-Reply-To: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
References: <20261208212023.2149318-1-song@kernel.org>
	<CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
	<CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
	<20261214152708.56270e66@gandalf.local.home>
	<CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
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
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 182612002C
X-Stat-Signature: hr4z4ggww7iwm1gk7abgkbs9f53djetg
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+dD8LtTf6w544TSj60CmBDMBOPis8nvI0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=BomARGDrlmQT2zoFkSmFvDXJEU8WCm8C9eiDNXKz/pE=; b=hn32VENWBm/pzGoCbuY6PL9OOcH4fgMwqWkEd619wNSUEVg3020PCykOekICiaRRGxjhCKr6a9JhmzzcEVA7RxJNzTPoj/RjSivA5ZrxLwFvGBKfahpsSRYVWXtLuVKXS7jE652qsrNLSMGzaxGDzAkLv65tkYXkb4jzU1BmywY=
X-HE-Tag: 1797342403-460724
X-HE-Meta: U2FsdGVkX19lPUTV0hT2Hap/LXNavZ+oFeCjHrNW9XratZTy9luN24Cziywxt+CgE3gRijOmwhy6WwO9pDbhTm+k6FrBEiF7d22E+ihqUbuNKZ7+rogjUoJI+Du21hXUbsWHJkK8vu6uVNKIUxqxH60kW5va7sGVZzI4fHKQD+LTPV8qgS/PF4oKuj3qGG4pw2SRw1UxaAG2nKiUXHoQjgbNHKD1CpOaDETjkydbwo4i7an+uIw2Y1BY1wMvPUzhl1cJUfiRBvsHRIVkkRA82NQGz/jW0Z0IaZpArPhy/wRrle4ZMcqv9bKfDohcc0mzx2RuHRLRrH4JtZJho9uzEPOPuYOIOOssrr2tBrMX8IcwngCw13WPDQ==

On Mon, 14 Dec 2026 16:51:24 -0800
Song Liu <song@kernel.org> wrote:

> Some patches (17, 19, etc.) in this set apply s/inline/__always_inline/ for the
> tracing subsystem. Shall we apply them to 7.5?

I'll take pick them up.

Thanks,

-- Steve
