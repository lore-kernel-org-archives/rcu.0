Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300394;
	b=bpv2PFIbglT7oo8VC+nDSNqL9CGdCjYF/CStCVIqqPp8g0rkepmORwfnpvTmRuMpsq73
	 FiIh9zl84vqlDKvDI/dmYZ9FETizDYNpACkbVKc577widJNZQyp0sOtAxdLCUJRsEJeaG
	 PC+QLVjNfMNaA5nwjgx2o29jGjPEoULNoSaR3E4OWB26ssWPCz9YFy9tTI/KQsh3qolFa
	 vWjLRtteHPbIc7iSuy6hWhLVI5LSndG21qJuNE1qm4ZgEiwDvtjXUN6Pw1zQUKLrnGKov
	 sW2kG2tc6lK4QoChASVrd4VM6AIN4HzkFyv+iMNvvnvVjzarULatCAnaSWzAd2JlhvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300394;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:
	 Reply-To:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-MBO-RS-ID:
	 X-MBO-RS-META;
	bh=vzBBvPvBAhFBbIdoIJxbyAyOov+mclB94CpxFnMcPQU=;
	b=I1PcT6zlNobAMwnToT+ZSZNFahuJf8hBsjLxw/iqfWA0xkJWk04ER8T2pmtDAkPeiOAB
	 ihysurR+CF7IawwmjDz5gTTVMEV+IqBET1aOhjNI/rYGsalDIPTU5wSwpK6dIjUGgdTO+
	 7Ta3LWb8DzNOs3o3UtSvk7L62qDs1aAIeYCZ7tmiYVkopzyvZn0wx4/7YvJt6X2KlNuos
	 egqBoLzo3dH3fayhr2I3yKMGexbRsM+rPPY1ncTp0rUOnKek1GqwvVN8OLCzMMBR/Qu2t
	 lIy813PFta6PDv49J41gzOMieiz9TOOFRh3OoFyB83ECtki/DVrpQcFjzkpdphm4ebQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=lvpzx6fn;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6C7606A32F;
	Thu,  3 Dec 2026 12:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=lvpzx6fn
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jgDGG10W8zKm4Y;
	Thu, 03 Dec 2026 13:19:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796300390; h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vzBBvPvBAhFBbIdoIJxbyAyOov+mclB94CpxFnMcPQU=;
	b=lvpzx6fnJwly5SoDvY9Np/j66roEaI+HU79lYbEGMXjqhjlkedmT+Sz+IVhEZNYyhziUVa
	hUwSoX7+de0XqwAAE3Aei7//zaHMEbKO2j2/cCXPKjhPtWOhARL61Vk0kUyIQLZrtXWPUN
	i1aGvvtAViFGHwSUUxc+5lcCI8yUKA5l6i92WgIZ/E3rVimFMPTq1bs88EmcQKfX1M0Oqz
	K8c+Z/1EikuJF6mFRxccg0nyHl3C/Ej5bgri2PaHvYJ2jv2PUnBk/sq+Bq1yFZeOP968EC
	+Nzymx+/2fP1us2k+EXzqm99bCZat1gGXLQpXVN/q4dVlc3pbe3lGKCW9IUX5w==
Message-ID: <7c9d8f5350894b20f258a0e4b1ff2540a9c62ed0.camel@mailbox.org>
Subject: Re: [PATCH v3 1/9] rust: rcu: Add RcuState
From: Philipp Stanner <phasta@mailbox.org>
Reply-To: phasta@kernel.org
To: Gary Guo <gary@garyguo.net>, phasta@kernel.org, Alice Ryhl
	 <aliceryhl@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron	 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Andreas Hindborg	 <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich	 <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein
 <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur
 =?ISO-8859-1?Q?=D6zkan?=	 <work@onurozkan.dev>, Sumit Semwal
 <sumit.semwal@linaro.org>, Christian =?ISO-8859-1?Q?K=F6nig?=	
 <christian.koenig@amd.com>, Matthew Brost <matthew.brost@intel.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, "Paul E.
 McKenney"	 <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel Fernandes
 <joelagnelf@nvidia.com>, Josh Triplett	 <josh@joshtriplett.org>, Uladzislau
 Rezki <urezki@gmail.com>, Steven Rostedt	 <rostedt@goodmis.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>,  Lai Jiangshan
 <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, Lyude Paul
 <lyude@redhat.com>, "Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>,
 Boris Brezillon <boris.brezillon@collabora.com>, Yuvan Shen	
 <yuvi.shen@outlook.com>, rust-for-linux@vger.kernel.org, 
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	rcu@vger.kernel.org
Date: Thu, 03 Dec 2026 13:19:44 +0100
In-Reply-To: <DNB2Z5056BPT.3TWRDB210VK0A@garyguo.net>
References: <20261202113914.1660411-2-phasta@kernel.org>
	 <20261202113914.1660411-3-phasta@kernel.org>
	 <DNAETMXKVD6W.235BUDGLHC8QH@garyguo.net>
	 <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
	 <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com>
	 <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
	 <DNB2Z5056BPT.3TWRDB210VK0A@garyguo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MBO-RS-ID: 2b927252521d20c94b2
X-MBO-RS-META: dxu1sgz59pi1rptn55d5q5by4ddok53w

On Thu, 2026-12-03 at 12:02 +0000, Gary Guo wrote:
> On Thu Dec 3, 2026 at 11:14 AM GMT, Philipp Stanner wrote:
> > On Thu, 2026-12-03 at 11:41 +0100, Alice Ryhl wrote:
> > > On Thu, Dec 3, 2026 at 11:26=E2=80=AFAM Philipp Stanner <phasta@mailb=
ox.org> wrote:
> > > > In C we spent years explaining to people that the compiler should
> > > > decide what to inline, with only some exceptions. Yet for Rust we s=
hall
> > > > decide ourselves. Why?
> > >=20
> > > We make exactly the same decisions in C when we decide whether to
> > > declare a function as 'static inline' in a header file, or as a norma=
l
> > > function.
> >=20
> > Then why can't I decide that foo(), despite only consisting of three
> > lines, is a slow path, unimportant, can have its own symbol and does
> > not have to be inlined?
>=20
> Why is `status` slow path?

status() may or may not be, but the hypothetical function foo() is.

This topic is being raised to improve my understanding, not to push
back against inline. I don't care; I can also add it to functions 5000
lines long if anyone insists on it.
