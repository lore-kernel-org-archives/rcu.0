Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946065;
	b=Hu21MZ3bUFxJNZoQ47UsWNAe8t59UHsdDde3EXXfTwCZ7QnrWZbc3h0s/zmiXh3zIJLf
	 RdWKxfZigxPtRXcw5VrQLJMV5lhGLYiVH0/r7hOx7MRek3EmdavPQ8xbsAuW3zGl1XD0U
	 +dNi+nOjUfUaTPTudqVOC7b5Wq2q4o4R6//zDGNYZUD6n9FwBBeF5/3xDWPUiP8StlWDg
	 0pzl5Yk51suuLONN/WN3YoX+lXr5h5fvAsaNTcOClFtb8G2K0MLcuwgHN9qk9QPaLJpXm
	 m3oAzMVPhYGdRpVKhkRAyr/npSZjsPTzUd8r4q3ERhKKCbVOIy8/FrtK17jFwvJCRig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946065;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:
	 Reply-To:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-MBO-RS-META:
	 X-MBO-RS-ID;
	bh=p32w5NNwuC5mLzuPp/QoKyr4v52mRPmwMLVqBwlrpoE=;
	b=nak7fTO+m+Wn5vYmxDO5SNbGAxnYqjn76fuCt+gHp+sjK2rgeRl0AcsEnHf1d7PpXOBO
	 cw937CJ5TGVPRBW/1Egdf0nzGJEZZNK9aCQOYC72yFh+QqQQU4lQgjuz3u9+fleejDJeN
	 jhVBFIjZ/CHMpa5BmJ1TDy9UibN9EuYXiraCNmYPRB/MQpOrZ5zNGxsxlKnx9Xwuz9uhC
	 dmN8cvuyIuB38lcuQk3OQtd5cQEMbfYTMzY4rvv6OKKPtIJm4CCRZAuJY+HnxhkjQRvOl
	 NEBTWZIHFA3a75KF8Kh1wVKq4U+LJr8mOGjAUEbf8YbYNTvzx5gHuAC4lvCGy6clnCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=LpbuxcfU;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE85B606A334;
	Tue, 22 Dec 2026 13:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE85B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=LpbuxcfU
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jtwsg0sdbz8vZ9;
	Tue, 22 Dec 2026 14:27:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797946055; h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p32w5NNwuC5mLzuPp/QoKyr4v52mRPmwMLVqBwlrpoE=;
	b=LpbuxcfUJCT0I2doz9a455KFnKQfcy+e1V4M7Ik6ZyEtINRoplXBaCBhGpP2Eu917GdQ04
	4/Aq7s28fjUggRNOzOr+RlQaKR+/bayxl6aKsDAEvi96zyFPvnuiLhKdJvY2xWt7gFIgno
	0shalMuvZpcw6Jj/F+OOVO8VXx2r2YnGGperfu8JDJygfhTl3WFUFUBDt6vE4ggJMXqhsW
	G8VDvAHiCB/NdZY95jNYMDGCBiSb8xUx4UGd7KERhi+/uSBfhpmsCXdlUQPwpnXBoGeH5q
	xyJz2cORTj35uXImedI0b0K0gMp0eoyJD/UWmpISEf//2dWSuMAROZNXkc/DeA==
Message-ID: <cbf6513c24dbd7b671a5b4752c4ccaefc550f537.camel@mailbox.org>
Subject: Re: [PATCH v4 4/9] rust: DmaFence: Don't drop on signal
From: Philipp Stanner <phasta@mailbox.org>
Reply-To: phasta@kernel.org
To: Gary Guo <gary@garyguo.net>, Philipp Stanner <phasta@kernel.org>, Miguel
 Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron	 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Andreas Hindborg	 <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross	 <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>, Daniel Almeida	
 <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, Onur =?ISO-8859-1?Q?=D6zkan?=
 <work@onurozkan.dev>, Sumit Semwal	 <sumit.semwal@linaro.org>, Christian
 =?ISO-8859-1?Q?K=F6nig?=	 <christian.koenig@amd.com>, Matthew Brost
 <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, "Paul E. McKenney"	 <paulmck@kernel.org>, Frederic
 Weisbecker <frederic@kernel.org>, Neeraj Upadhyay
 <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett	 <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>,
 Steven Rostedt	 <rostedt@goodmis.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>,  Lai Jiangshan <jiangshanlai@gmail.com>,
 Zqiang <qiang.zhang@linux.dev>, Lyude Paul <lyude@redhat.com>, "Joel
 Fernandes (NVIDIA)" <joel@joelfernandes.org>, Boris Brezillon
 <boris.brezillon@collabora.com>
Cc: rust-for-linux@vger.kernel.org, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, rcu@vger.kernel.org
Date: Tue, 22 Dec 2026 14:27:30 +0100
In-Reply-To: <DNRA3NO1PGKO.1GYFI3ICRM7C5@garyguo.net>
References: <20261222101534.620641-2-phasta@kernel.org>
	 <20261222101534.620641-6-phasta@kernel.org>
	 <DNRA3NO1PGKO.1GYFI3ICRM7C5@garyguo.net>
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
X-MBO-RS-META: 8gnsopt6azigooe4f33m38aurbhidrrd
X-MBO-RS-ID: 1c18d17453301520185

On Tue, 2026-12-22 at 13:00 +0000, Gary Guo wrote:
> On Tue Dec 22, 2026 at 10:15 AM GMT, Philipp Stanner wrote:
> > =C2=A0=C2=A0=C2=A0=C2=A0 /// Signal the fence. This will invoke all reg=
istered callbacks.
> > -=C2=A0=C2=A0=C2=A0 pub fn signal(self, res: Result) {
> > +=C2=A0=C2=A0=C2=A0 pub fn signal(&self, res: Result) {
>=20
> I think Sashiko's comment is somewhat valid here.
>=20
> If we only care about not dropping, then this could be `&mut self`? All e=
xisting
> code, by owning the value, would be able to use get a `&mut self` (maybe =
need
> adding `mut` keyword to bindings if necessary).
>=20
> Even if fence internally make use of the lokc, `&mut` still capture the c=
orrect
> semantic meaning.

What would be the advantage?

My understanding is that you require `mut` if the underlying data is
not synchronized, which is the case here.

P.
