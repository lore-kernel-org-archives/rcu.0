Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798048601;
	b=decN9rnssjLlJlUuemrvwjXTK3S/+JReZVeOQs9cOT3DVUfQCa5BNHcbMONrxmM83JqO
	 quTTrZx+YoISWMf6qTFmvB1h/mVaEzecICMzICRYuqyjwUyVcgW+p7AJ6k2FaXB04u+d8
	 xsbWc3PoMTVKrMDh4JPVMIetZYjmI4XHqXnM0tyv2XZCCHx1Ay03BHvFxD+OoqlTPAXrE
	 kBl07eSHsXWaukwXbrvHviJPm4aJ/GoJN0lVgZM/SrwSOsK8FpRhj6vLgZ47gXbyl7L49
	 CDQsFBdHn4vmbTYb3UiO3xre+F/kbxnsqoAx3Ahtgrvw9c4hB8ceWJhosPXd/5Zsbfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kmxYsqrAFr0Ceys9eyHT9uEWVXibMGff7kWkcbdbOA0=;
	b=dbzC6yATZI1wd9zZGqPfFvyYAmSlyX4B0oDs+OP7wjNjTQxTRwso/ODkm+sK/87kwZAc
	 53ihuM7wlKXdFcnFKQRuATPKfb3ZJ/DR7wjjMn7qwukcDuFOLsb+TiIGtk0LCyCmSGr7A
	 HZp9yxKXRq272B8Zo08n3N+OZWGnH/UyZrX+8iaCTYN59ONy8G8mfhHMpQTC31lvm7pvR
	 Ps6CWrR9ZXser4+ht4B2mMPthSjxLVaZuzT7al2PTdrvUr6gS5dt7WjHeDHSxx2FxI0Ci
	 jEnRVO4rx79Zesv2Z1CqRjYqFnNd+ONgRdPYRAhP+Xf8t4rtqXvjPI6i9HVFit66rBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKmNsQR5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480F0606A31A
	for <rcu@vger.kernel.org>; Wed, 23 Dec 2026 17:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKmNsQR5
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so2388804a12.0
        for <rcu@vger.kernel.org>; Wed, 23 Dec 2026 09:56:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798048600; cv=none;
        d=google.com; s=arc-20260327;
        b=Q/xwSdGMEUytLJC0sSReU5oTFxXzjg2p7lDptsC/DRQBequoWiG+3CtOBPTnHi8L9M
         PAdvFskvHii0qVNuMZ5kJQ8yzg78tpP9O84dE0iecwPi8mLlSny42BN6x2n1n/vt9mdp
         2HXqm8FJZWbpVyAkVnjM1+s7OMaGqWZY0gGP6yiEYbtrf9vOhWg8qgbHDn9woAATTU5l
         Y7hkUXpr0BocVu8zuPnVJxWO3Y6mxRyWLa8ASWc4Mts/tJJvZoTq5b11cV7HDUTv5Hhg
         jbk5THa24Mr/xVYZCy3XTWyLhvzLxn9rxtJopsxR3GGj1tQ+4AYQChqjQlCih0GS0EPD
         KaWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kmxYsqrAFr0Ceys9eyHT9uEWVXibMGff7kWkcbdbOA0=;
        fh=OSNaXi6+DAnj1/xAPE5Ot9AiUSUWN2fkMvVcb6lzodg=;
        b=pq9SjzGwoVoxRKyIYEKI7gWuk854zTjNOYDROLZHpUGtQZeRK5brVvMrCNuK7k1dd0
         wE9kgCZJhRqEqm3L6GwvmKlCz2Wg1NwpvMB7ZsT7IfoVo8XNc/hLW8HWX6q+Xncg077g
         N4QhAzsTf/nAjSMTGz63QPyxK8JDm91AmrFMnGCgAO7YV+C/vysflz4dzCqEbISEWsTJ
         TZr7XSw+wsWvu02WFXlER9nELT6SzFhaEzj7QIQ7IfvHLU7ZkLtj99iKZvtaa187xVtR
         Qt/fd8NxRh6hkAbeDxs5+0N5TID/jKx8CO5ScJX8v8ZH/gwn2cMgjBSVCOkHiGqS3Ez3
         Y76Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048600; x=1798653400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kmxYsqrAFr0Ceys9eyHT9uEWVXibMGff7kWkcbdbOA0=;
        b=tKmNsQR5ZZO5aE+Otwu8d8PunnzEPqI78Ufod1MFzcvleJnA/y2xMu9Shw9Jh/QOoT
         a9JEXwbzhwNcF03T1TocfzTsGReqKkv1gxP+4wjKlO4gpqxDV98x/eJrdQjII2wTNKVH
         /+t0w1HSuPCSKVjR/kEWKnQlfi7xrpHpUOkqDhpVPmGUtocAtR3js/gqubyNQummppiD
         NNJCkJwqp7FPVcuJ0c56MoXw8hzaafJyX0hmhM+4XV1eqbwVCVxGfDMXESQM6ZK4FYNB
         mdoEO0HU5+gT/wt83NqRAZOAM5U+WPmuZciwrB5JOHqEYlH0VRTdBUywcMOnxGf9R+ET
         q9Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048600; x=1798653400;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kmxYsqrAFr0Ceys9eyHT9uEWVXibMGff7kWkcbdbOA0=;
        b=CTjbmvJv4j3ZoiglAqSu8EibrsQO+S564++rg9pC/7Tczvp4gss02VP05hRZWfkQ/9
         9ODa3nljfvVl7IJX1nwHQ+sivFWbkUh6wyI/puGAmhghtgzT3haLi1kaN8M9LrSVXMn5
         broYPgpMKVnZEbymRJU/pR/QkyABA9Ev/NHx1lFl3eFxZ+ZkqK2YkYIt8OLbMyIjNsrO
         ZUxaY3xInVGa52J77Doe6VPIvy/nKpfHkLHGQ7CKg8rMRh91VKPvPchz3SlTNGygLM43
         gm+0FzGT0QVDPusHTP5E/1KDVm/+6N4VAHpvi7kLCvPO0A3eQjxX+YpmUhcUfpx62TXl
         lSqw==
X-Gm-Message-State: AB4q+uHAdqZioZeYca3k+PrgTvgDzzfNwUHcigv4VmR0pwP86mMsbi/D
	LmgT8hLdH9qfr5TOx0uPH+eAUsRyPvlaINOzSvDsf7DDgI0TlAaDc/0W1P2driIsdI6m6MVir7N
	GrGprkxvmLWzs1ApGT/0lSJuf0KSAzo8=
X-Gm-Gg: AZFdTZcyCrOPwM2LuxL7pZQ07MJJatuSkY5pHSyX7ZC4B0ao6f8fIeHw0pNyLEeFSxK
	V9d+76gzlTAjbv26OjdVkpUuZ31DVkRFuE+CSCTa4ZaqqWXOG4BXV4WF/McDFH0sdg6eE5wEoY5
	wT3Gkghk6qCfEEHmeAwhlMyc637fb1UOA0JoWGZh2wmDwXfDxCdqlAx9R36O85i7dPHCIEVBoEZ
	z4RyGEWp0/eN8sL25D4TSVcH+uvQIqGLcXIy/1bZMsC/PQnyiUxgElnhpOeXOj0cZ+p6PUq+dep
	CAFLrG0tVVyITivRJquue97QKvL2Bg58sQzvP69Oz6vYS6CQAKKUrpgnzPh1ruElCN0NL4evoEG
	8qLjqysIGm1EO64ZwxJDyFPOzgqqUKN/StAW6bSLdAn/1Mxe2oRAhxGVITU20lB6kvY/Rjo6v0w
	Q=
X-Received: by 2002:a05:6402:3643:b0:6ba:a79a:348 with SMTP id
 4fb4d7f45d1cf-6d2ff9c77b4mr3964903a12.28.1798048599453; Wed, 23 Dec 2026
 09:56:39 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223030007.4162006-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261223030007.4162006-1-alexei.starovoitov@gmail.com>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Wed, 23 Dec 2026 17:56:27 +0000
X-Gm-Features: Aa3M54pUxa9FnlRrAJn7otDUM0QF6rJWNDDUlg1gEDeqhntKwJkSM_liX_NBfP0
Message-ID: <CANk7y0iqTBgp5TL-d1GLutWXPpbUqjMzpMkdf=nXqNQDVwtSLQ@mail.gmail.com>
Subject: Re: [PATCH rcu] srcu: Don't take debugobjects locks before
 call_srcu() defers
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: rcu@vger.kernel.org, paulmck@kernel.org, jfern@kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 3:00=E2=80=AFAM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> From: Alexei Starovoitov <ast@kernel.org>
>
> call_srcu() can be called from any context. BPF relies on that when it
> calls call_rcu_tasks_trace() from NMI and from tracing progs. When irqs
> are disabled call_srcu() adds the callback to an llist and leaves all
> locking to irq_work.
[...]

rcutorture's nmi_calls hits the same lockdep report for srcu, srcud
and tasks-tracing, and it's gone with this patch. A deferred duplicate
can corrupt the callback list again, as in v7.4, so I'll follow up
with staging entries for SRCU like my call_rcu() series [1] does.

Reviewed-by: Puranjay Mohan <puranjay@kernel.org>
Tested-by: Puranjay Mohan <puranjay@kernel.org>

[1] https://lore.kernel.org/all/20261221145459.1796926-1-puranjay@kernel.or=
g/
