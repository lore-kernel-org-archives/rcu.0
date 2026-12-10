Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870573;
	b=E1fVCJ2Ipyr76H5hCjz+ggOrgxPlvj9HctpzNx7U8ylqEwATsTu71ek+YBQIWlDWSKtJ
	 cMMtCSnDbuxAjgDKcv12YE7oyicIsXyr9RXa1T26KtIoVv5AsXoUv7u7MY//ejIX/eRLD
	 Qb5DCMEL3hY9kqaOrC2/q51eo2jQaGzHH6B4pMY5HkOyJwsEXiEzsncGcTyfRgNbWm1eU
	 fXPtmIV6+qNHQe1w9Vgh2Y/H4g7ff1cahcsPyojHxPqT9Qs7moeW7TC9EoR64n8NLogFs
	 9aMREAPYL+yb/lB2km666es+A8fflLfYHkS/GcnHG9SMxP1qAzdTVyROwJofp04QAVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NrRCoyZ62HfRI0kxFUV23JBw7IxyY4vDWGY9csQaabI=;
	b=Bx1GESem9uRbVWy9Foi8wu5aoSqSQ5VRlQd5/kM7P0UrKz/bOev5YhzFchhsTHefswcd
	 0X1/H8a/5lLicVotojg77BIuNNmwZ5VTF/arKJ8hDG4jyAPsW3jRPoiIrxIiK4RZK7a4M
	 bcJ9yqT9M6jO/pxDRJLciimqTABeqJ8IUlj5I+2fpXLgDFM/rOIIh4vppJt96wc6z4eTQ
	 mLiIKbzCbhYQXYIfHMFwMIduz30mheOfDOmcsebsWy8rfhRkzREYZflsS/cmlqkrhYz5n
	 CHt7M+PbK6Yk2FjybnGcL23YZCSdU0LVIV6vMtn+GIyD12wkSb87Jl5OSVDnGsLkLUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZhvn8Aj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400C2606A31A
	for <rcu@vger.kernel.org>; Thu, 10 Dec 2026 02:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 400C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZhvn8Aj
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so4120885e9.0
        for <rcu@vger.kernel.org>; Wed, 09 Dec 2026 18:42:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796870571; cv=none;
        d=google.com; s=arc-20260327;
        b=G3yTS0dizn6CW/bAs5m97VsQsgNv94LTHen6lDKXeSuuN1ZHPnIRHbbfVsM1MQAJKq
         ENOihF9sJwbQ20S5CTOdxHUkt/NERfLx06n01FxB0o3uEqdgAytynnjCic0siXq9qZYt
         IDgx7HRunsKl7NJbeSERKUga1H+tqZJBkddey60HXnDTqlri2kreY8DjDjgdsT/Q3Ky8
         SBx9ZwHN++W6ZJhq8WCTPy4fTXcAj1dfXyHyPuDAuna0z7PXXRoefIxr97bxPnYbre2W
         ZCPVZKx5JR6VMAko5NKopIXz8OmLBenIlHd+60HGpawSbtslbqDiN2Ircfk1dgJAJaje
         kBgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NrRCoyZ62HfRI0kxFUV23JBw7IxyY4vDWGY9csQaabI=;
        fh=u1pJ+Y+etLMf+gqa0Kbmuwuuzf3sFNYvP5ZEJFXo0mc=;
        b=YbI5h5ImGMatpCOjjC+2Md0nskwSR19MOfsBPcBdDlsA02Q+lyH3wa24oQ9jxweFDF
         y0YHOzUzYvOQnjk11RKSmnfBwvdW675AwZsePrmHHry12RRhW7mIFuQ8oc/S/2xFvJ/W
         80MCk3Qvi6CqGDgFOWiGdcsBKgruUomXNeOcWrw2ZQRWJuWfKDfl2nmzMZbO8c2kn+f4
         viBpc6u18A756qSS51KsO0QdCn3U+MJg8+lUpKtq/rq0M+sqbMPNXFAMvbs1UCJk83QY
         s5EO8LwHYOrR6gzYjwjp270ulp6Yl+k0tVKFrQfGx6pim605JAG3D8JwwqM4fb4B6ZEh
         GTLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870571; x=1797475371; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NrRCoyZ62HfRI0kxFUV23JBw7IxyY4vDWGY9csQaabI=;
        b=DZhvn8AjjVKFNThbLHsBCxJAx9m83okey/e2rYg8wE79w/5AobTfybJG8wn+9+La7Z
         0FBsJl9ZI6WEj8g365s2TSkzMFo+4BScSeYFdo0jFu2ugiKR2vD+j1MksmTNxSDTFtn4
         QETEpjoI/RBq8GIU7Uoyu3U8+eWyFF1S8QLJXKujgNazxC8m+JvoVzQR1jay+rmuspPO
         H5BY8DicgZhDGeZi2VXwLaupEtE1UPPvnDZx+befZvmMPgsXy3AEapjEuUAI9uAmOe0m
         8s9/AZC2mVHB3LVZ//d2sR46egR4nhJLn2kkpPBQ5ik4iuj4mTaEekI8xCaa7KkaZtiH
         Uxxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870571; x=1797475371;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NrRCoyZ62HfRI0kxFUV23JBw7IxyY4vDWGY9csQaabI=;
        b=JlDzkVQOtpg/oghqZdFXnYqTo7QdA1n89GPPEOB97iJ0+lxiPXPBQaIBa1klS8in0P
         Amfo9kUjpZnV25dFhfgIL+ZrUqX0YLfkB2ixahszI6Tlj8mhQc23M2toZWIfLkI2q/29
         qfkDm1tSZDTmgsEZHPMigl3TVA49ux1OzZx5jfyuMZci+13uJd6IPF+28RRSgcKiTweM
         plXrqOEn3TAYnBq28s0PjRTy4sGeaV64GJetwuxWedYMrJHG7OhBBDFFfYV7de9e7qWN
         B9Y3zv0vEmU+/NQFu0babNz0Q9g9JSyybjrd8tsL191C9KwA/rkxBoSeowSaFf2c3Shp
         9DlQ==
X-Forwarded-Encrypted: i=1; AL+hErH6OzuBHbwTtl3m+l7D/BBy3nY1tWhiWjGruM+vKop2zQ6g3GDf+w94o98mBU6s6OdPY94=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gEcpPm9FCWWDjkrPJ7EbWFn1dRvLRDX6JrKzAEkNHiB+4Gd6Z
	BfRVeFwintrkLKzmfMxBbi2Qk7qtRdbkH915AvyNzuKFT/nNDtZAYcZmLSPdA4tbrNqEM/madN6
	fSVr12ttx6tR+atFrNTF1vjJ00sFnzAU=
X-Gm-Gg: AZFdTZfIf15bNETvTtN7wtyvOgLSZP1eyKDStjeFgsb2bawkwBuiXw1arDWJw1hOa18
	GGjC10nf6iqvj8zNLsl2I6oLbHDgsKCtmkGU1qQd5yzk13++n6F0nw09dQwe0tXCQKvECQA8+/8
	ZzBkrUiVSIBb/p/zqwiPqAsIAsvbf9uDwpnNX3GV4lJ/Y0HyWkwsQigDckK7sA1NJhB7/S1BLu2
	xaaxQLcxOF9FSli19IoXKcoBjgRkTZorxBUzP5vLrXqYlgip14wAwgr+exACdWtzDSeVduukXFR
	6icHdNP4r3no1bhgROFkDYIWQTZmHVuptH7gaqNrGqHyntapbFfWJ7fqED+N6kLHYxWmlkoval4
	aPGy2ziIYfcaN3st5m+DJz1fN5AwW9vAkYgiZ14R+WPuQOgs8UeOT0fqGpqSZwhSDvpNgfV1bHn
	W3iP+tDs7wfKbzP1uaCx7q0LNBFfwLW6Z0PylBNzO19hV717a4htAfZR4npHY6GiEThNAR1HCWa
	1k=
X-Received: by 2002:a05:600c:5493:b0:4a1:c27d:e1a8 with SMTP id
 5b1f17b1804b1-4bc19d6cd65mr19618575e9.10.1796870571431; Wed, 09 Dec 2026
 18:42:51 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201161815.1637481-1-kunwu.chan@gmail.com> <aa76878301c5feb8ea0cdd2c6d0a6c3d7bb9db56.camel@infradead.org>
In-Reply-To: <aa76878301c5feb8ea0cdd2c6d0a6c3d7bb9db56.camel@infradead.org>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Thu, 10 Dec 2026 10:42:40 +0800
X-Gm-Features: Aa3M54qGNy2XxYrcB4D0Oiwe6NUDJbdVxo_Pn5ae3EcmQlUxCzqz6wYjtY-eXjg
Message-ID: <CAN_Opa9Go8x+e3X3ctV5ipkpwdFSfifcfjOtjd2-VCdT7SBbrw@mail.gmail.com>
Subject: Re: [PATCH 00/17] srcu: Try idle expedited GPs in the caller
To: David Woodhouse <dwmw2@infradead.org>
Cc: paulmck@kernel.org, rcu@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>, jiangshanlai@gmail.com, josh@joshtriplett.org, 
	work@onurozkan.dev, rostedt@goodmis.org, mathieu.desnoyers@efficios.com, 
	dave@stgolabs.net, jfern@kernel.org, frederic@kernel.org, 
	neeraj.upadhyay@kernel.org, boqun@kernel.org, urezki@gmail.com, 
	qiang.zhang@linux.dev, puranjay@kernel.org, shuah@kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:21=E2=80=AFAM David Woodhouse <dwmw2@infradead.org=
> wrote:
>
> On Wed, 2026-12-02 at 00:17 +0800, Kunwu Chan wrote:
> > David Woodhouse asked for the reader-free fastpath to also be used
> > from synchronize_srcu_expedited(). On eligible idle Tree SRCU domains
> > with full-barrier readers, this series tries to finish an expedited
> > grace period in the caller: when both ordered reader scans pass, the
> > caller avoids queueing its completion callback,
> > sleeping and being woken by the worker.
> >
> > The attempt uses the normal grace-period completion path and
> > preserves the guarantee that a cookie obtained before
> > synchronize_srcu_expedited() polls complete after it
> > returns.
> >
> > Preemption is disabled before either mutex is taken and held
> > across both. If either scan misses after the grace period starts,
> > irq_work is queued before the mutexes are released so the worker can
> > continue that grace period while the caller falls back to the normal
> > synchronous wait.
> >
> > In nested x86 KVM tests with the vCPU stopped and no bus
> > registration, memslot move p50 fell from 8.95 to 5.15 and from 12.58
> > to 4.77 us in two paired groups. Immediately after MMIO eventfd
> > registration, the first wait always entered with a grace period
> > already in flight and used the worker, so p50 stayed near 19.6 ms;
> > the second wait completed in the caller in under a microsecond.
> >
> > With one sleep between calls, single-writer expedited API p50 fell
> > from 17.2 to 3.0 us on four-vCPU x86 RT BIG and from 24.1 to 5.8 us on
> > 32-vCPU arm64 RT BIG. With two arm64 writers, p50 stayed near 39 us,
> > and the x86 RT SMALL two-writer p99 rose in two of three pairs and
> > fell in the third.
> >
> > In an unbroken FIFO loop, the first sequence-maintenance fallback
> > keeps later calls on the worker: the fallback callback wakes the
> > writer before the worker drops the callback count, so the callback
> > queue never looks empty. A sleep between calls drains the count and
> > restores caller completion.
> >
> > Patches 1-4 prepare, implement and tune the caller path.
> > Patches 5-11 add parser selftests, report completed writer waits
> > and add optional expedited wait bursts.
> > Patches 12-17 print one final NMI coverage record after the
> > producers stop and callbacks drain, check it and document the workload.
> >
> > A successful run without the requested NMI activity reports SKIP,
> > and a missing or invalid final record reports FAIL.
> >
> > Tested on x86-64 and arm64 KVM. The base and every patch built with
> > W=3D1 in ordinary and PREEMPT_RT configurations (36 x86 builds, plus
> > the arm64 base and tip).
> >
> > All 43 x86 KVM runs met their expected results:
> > SMALL and BIG exercised NMI readers and callbacks, both
> > PMU-off runs reported SKIP, and 60-second hotplug runs matched
> > NMI callback counts.
> >
> > Directed trace runs covered caller completion and both forced scan
> > misses, with the worker finishing the original
> > grace period before the caller queued its fallback in both cases.
> > Two arm64 RT runs converted SMALL to BIG at runtime. Eight LKMM litmus
> > cases gave the expected results, and the writer-progress and NMI
> > shell suites passed 33 and 31 cases under mawk, gawk and BusyBox awk.
> > The documented x86 kvm.sh recipe needs the separate QEMU CPU-selection
> > fix; the guest tests set the CPU option directly.
>
> Thanks for tackling this! If I recall correctly, this was intended to
> help with the problem Sean was dealing with in
> https://lore.kernel.org/all/20260309193059.2244645-1-seanjc@google.com/
> although at this point I can't quite reconnect the dots to explain how.
>
> Or maybe I'm misremembering...
>
> I asked my friend but it said something about poll cookie guarantees
> that I didn't understand so I'll ask it again in the morning when
> there's coffee.

Hi David,

Yep, you remembered right. You mentioned the fast path in the MMU
notifier thread [1] and again in the Atomic SRCU thread [2].

Thanks,
Kunwu

[1] https://lore.kernel.org/all/8cd4aa65b1b499d4c614aa4cba445b6aeb89acf7.ca=
mel@infradead.org/
[2] https://lore.kernel.org/all/d622a6ed07845e5b7c5ab87446ff8b622b4b80eb.ca=
mel@infradead.org/
