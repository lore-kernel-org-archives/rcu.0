Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796696926;
	b=C+AoutRyULHxgRKjOqrq7LZJwUtz/reacJq6k7mVKLIUi+lk3iGZDoWfIYzJeJiqNrPP
	 rnG8wXNtDxHrASw3n1azDrb/jWJi5Hzk/oo7bnkdPgG4sEnybVzYrhspLit5swxFwTktC
	 ZNyRCOfoOfGl8KPnvcnT7xDULlxPxFC9UhJ0xbq0WUWNefIpHjF/iba7lk2dzcHLZYrk3
	 ci5ZR9l9opxf9V4DSXrGu+ea+xJsQYEPHjFoSDEOHx+Y+PBFBuk1KksDi/c74W1NQ6CZD
	 UpPB6QRoKkFYBBVAghmAT7tnMYpsPH9p0Ydqflpirso682eR2RKdiJAsTsFhDgyhXEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TScjcN5j+YTHdEf1lLH1hs4G1uwahNEWNW47oikrq+A=;
	b=OJGLjVt7HyrojZhFeT8J1iScAfCLIvwarhAgVbou3h1cS5OPyq/U0/AR+kvpGDCVuD8B
	 VFsZeTTeQBO1lKhpWtlgWnuFBcB1exmgzePd4nxqBpA4yUTbFhdeQRIqKKgM4QMbySYIO
	 C/eOOcj+NC54GqDmGz2dkRXvskywa/o5Rhw8h8vuSkMBPv82tKFrjem+ojE8uT6/akwC4
	 E7G0sfOWYrWxR1BhREFUbFc+RXlfC8+Of8QQBKBB3PV/xDYaJgqLsenNvtViSyO3fzDU9
	 RM7akiHbbN3ajVFs9hTZBg4ulZRXKfxQlfmo4fi4JkIjDciV5FCA6yXneXetoN8Sl/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+MvO5zB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863B9606A330
	for <rcu@vger.kernel.org>; Tue,  8 Dec 2026 02:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 863B9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+MvO5zB
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491846221ffso3492181f8f.3
        for <rcu@vger.kernel.org>; Mon, 07 Dec 2026 18:28:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796696924; cv=none;
        d=google.com; s=arc-20260327;
        b=GUkmMjatfYDbODKDgzkwFoXiz8So5vxCnAf4JN8O/5pJFq80b6GXF0WLIMGK1EoS5Q
         1ikg9bmU6oYVP6jOVysanTAc25zkD9sYLyqnlH6L24w4FS3SLC0T2hDLRhhwIQ+h6EsE
         xii36hleUjcX8AkV1YEtL9/H3U/FVUag6WZGmBmRqOohzKkg06zEtgrYx2y1DK05nYU6
         zxVIXU7q7cAZ2tdqM/OP5RFc5gT9gon0lJT2fxcEfOJh+fEaHNWzzOsUqBhvC60DQ+YB
         GDXXPwbGKp/NnK6PclmTmHRdtjSBPP31zHojbhWLrWqzRgj/qdyRvhXVAoTyfjhk53o6
         UEDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TScjcN5j+YTHdEf1lLH1hs4G1uwahNEWNW47oikrq+A=;
        fh=wB3XFr+xEagbeDlNhYLWxKwELtqo1Ndj/zj3LcPiL+Y=;
        b=kFRE4hEIQSDpBowhlogBNLknO0eLzRyzD6x+8J+il1dk5opeegzeQxbw3va80EdDpi
         KpthR5cJPaQiLFlZ0SIYIleislAc91qkUjlyuMwB3aEMjoxDQd7cpFXWgtlfJtHVWbU6
         moTHxnTSvGgMh3uGXjGWaBUd3knmjqLdAiZumVaerZKzLItxGVnMwlS3pz5U6NiKJNOa
         QhTM/sL2tGW9y3MCoJ1W4Ji+HsLf6pEBp6asFjpcIX8CT4APCu90ffax2Eu3seNQGMP6
         GuVDW9RLcYyORRMy2oTampls3JmR4FhOEzycEtYprGvJHqkCWMrKr8jksArHtVzGpzk0
         qE1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696924; x=1797301724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TScjcN5j+YTHdEf1lLH1hs4G1uwahNEWNW47oikrq+A=;
        b=S+MvO5zBBQnhqgu0wCK9rhIhqyW+dg9Nk629aPAW5TNHSQfbKECurrBfKWXcpEduBD
         5wUa2kzxBwzSrWnusS/L9CMTTKzoohEDolol8pO8C+J+PQyA3M9cX0oZ4kbumYTNmM0k
         k/KMi+sCrbj3ptorfftmZUSSxkTNwQZCBDSF43QcUOlsT89ThWWWxNT6W6DI7RU3iyn1
         29ZWYvsOKBXeXP8swTOF7w5CagbujW/OrAx3pu/At66FnrdmSDoQciSjiq+f6gJnY1pX
         DWMFlOjsJada215F/bvOza4QhB8A/QZfkVFKmNKwUkP1yal26ZxeWk860zY7aI7owi3R
         TJZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696924; x=1797301724;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TScjcN5j+YTHdEf1lLH1hs4G1uwahNEWNW47oikrq+A=;
        b=yNnaaZOl1dcKpsz1QXj5FTs4fBps5pYYMl+pFgAuoDOLTmZMhlfqtzBEAviDyiDd9G
         sVIY5Xzexa6jr2eyXjppKvA9EbXGTne+NKqrEGrjGmw0AJQ/CQX+fTGRbAKeP/SVoms/
         8Rz3L4bqBqKgyyaAmZz1m17F+GCA2sIUUfmHRIXI/qoCU7b+UMrcUx4j9HJB3XwuYGp+
         5LLoVeeUNkPcJYcHHNfJsW62uMWbLBq8cHDfzC75Bdfwv7FPTufMD9kjr8BUVLrrDmzM
         qMDUOtbmomHTzG6kz/BtxcVqQCnMSFB9I1DW8LOqfDjJZ87SHbnOupLewlIw4RV7V8N8
         mHTg==
X-Gm-Message-State: APuU4Z8cIuoW2SsqvvIJ9jw/orcuENzKp5zWwLUMPezMkH+aXNUHOYVb
	9b2qx3CmtTRhPz3AR0aznoA6woun7aEyRvk8WuqNNHKoof+8ACxos++GFjtn7Szxozq1Ldp+iFn
	UqhmI3p61cdPS2jriKQVEH/87oHCKPIQ=
X-Gm-Gg: AZFdTZesW673JR5abJR5QDXu9BccP8p46bE/PlL+W04DfJq+KFbgOA1yJvlSeL3uTMc
	KfyNYF2bBHjTMe2vDMQ6YgRAg6PC1nSshbPs5cxPomzhREeZi9ucaxikGVgnVi9767pfRpAfSua
	IawzkwU2aCXnnP8GbcPAygefltcIgxOCbqkZ7SYeV0KvssiaiqV+ENceNiyvyjMRRpo9lSysJMo
	XOrevnC6srHbKOZdCUEtCCk87WgwnRGR1dtywwErolnf+r7CETtgKcPWz0LP+KVxTMuhJqP3rZ8
	+RD2LhVu6dEechNGOR0BTsdROeVizM7W3hvz5dCtyT0zKG9d7p4gfWEHpsR5xDVzdCw3TZ5tqpp
	y8iDqK9L+gvUicNJwwdRQOlPd/gGc4iXqq4cXZWl+slOwMAjjhSIJhuQnxtF90ZruPNnOunomno
	quOVASs9zUcugiC26kEQ==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id
 5b1f17b1804b1-4bbeb8ae760mr224904245e9.22.1796696923367; Mon, 07 Dec 2026
 18:28:43 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-6-kunwu.chan@gmail.com> <4bf8cc09-20a9-42af-a04d-b640b785a32d@paulmck-laptop>
In-Reply-To: <4bf8cc09-20a9-42af-a04d-b640b785a32d@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Tue, 8 Dec 2026 10:28:31 +0800
X-Gm-Features: Aa3M54oSN_uGoSpq0eRnpdw5Pa9Xym5MIsqJQgqmqXX4UL_cmf6asFFeZ86xvGw
Message-ID: <CAN_Opa-P3Gv3z4OWpQ-8Duzx3oyZORoAsXYQLwWqLKfScaYauA@mail.gmail.com>
Subject: Re: [PATCH 05/17] rcutorture: Add selftests for console writer progress
To: paulmck@kernel.org
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com, 
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org, 
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org, 
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org, 
	shuah@kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:46=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Wed, Dec 02, 2026 at 12:18:03AM +0800, Kunwu Chan wrote:
> > Cover legacy writer-progress detection in parse-console.sh before
> > changing how it compares or interprets counters.
> >
> > Require each parser invocation to exit successfully, then check the
> > diagnostic generated for that case.  Clear any previous diagnostic so a
> > reused result directory cannot supply a stale expected failure.
> >
> > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > ---
> >  .../bin/parse-console-progress-test.sh        | 72 +++++++++++++++++++
> >  1 file changed, 72 insertions(+)
> >  create mode 100755 tools/testing/selftests/rcutorture/bin/parse-consol=
e-progress-test.sh
> >
> > diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progr=
ess-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress=
-test.sh
> > new file mode 100755
> > index 000000000000..bc51b598291c
> > --- /dev/null
> > +++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-tes=
t.sh
> > @@ -0,0 +1,72 @@
> > +#!/bin/bash
> > +# SPDX-License-Identifier: GPL-2.0-only
> > +#
> > +# Check writer progress through parse-console.sh and its diagnostic fi=
les.
> > +# Usage: parse-console-progress-test.sh [parse-console.sh [result-dire=
ctory]]
> > +#
> > +# Author: Kunwu Chan <kunwu.chan@gmail.com>
> > +
> > +set -u
> > +
> > +bindir=3D"$(cd -- "$(dirname -- "$0")" && pwd)"
> > +parser=3D"${1:-$bindir/parse-console.sh}"
> > +if test "$#" -gt 1
> > +then
> > +     t=3D"$2"
> > +     mkdir -p "$t"
> > +else
> > +     t=3D"$(mktemp -d "${TMPDIR-/tmp}/parse-console-progress-test.XXXX=
XX")" || exit 1
> > +     trap 'rm -rf "$t"' EXIT
> > +fi
> > +mkdir -p "$t/tmp"
> > +t=3D"$(cd -- "$t" && pwd)"
> > +nchecks=3D0
> > +nfailed=3D0
> > +
> > +stats () {
> > +     printf '[   %s] srcud-torture: rtc: ffff888012345678 ver: %s tfle=
: 0 %s\n' \
> > +             "${3:-5.000000}" "$1" "$2"
>
> The point of this is to generate fake console.log data to test the
> torture-tests' console-progress checks?
>

Yes. Each call to stats() generates one writer-stat line for a synthetic
console.log. For example, legacy-stall gives parse-console.sh two samples
with "ver: 106" followed by the SUCCESS line, then checks for "GP HANG"
in console.log.diags.

Thanks,
Kunwu

>                                                         Thanx, Paul
>
> > +}
> > +
> > +check () {
> > +     local name=3D"$1" expected=3D"$2" pattern=3D"${3:-.}" actual stat=
us
> > +     local dir=3D"$t/$name"
> > +
> > +     mkdir -p "$dir"
> > +     cat > "$dir/console.log"
> > +     printf 'srcud-torture: End of test: SUCCESS\n' >> "$dir/console.l=
og"
> > +     rm -f -- "$dir/console.log.diags" || exit 1
> > +     # The parser reports these console failures through its diagnosti=
cs.
> > +     TORTURE_SUITE=3Drcu LC_ALL=3DC TMPDIR=3D"$t/tmp" PATH=3D"$bindir:=
$PATH" \
> > +             bash "$parser" "$dir/console.log" "$name" > "$dir/output"=
 2>&1
> > +     status=3D$?
> > +     printf '%s\n' "$status" > "$dir/exit-status"
> > +     actual=3Dpass
> > +     if test -s "$dir/console.log.diags"
> > +     then
> > +             actual=3Dfail
> > +     fi
> > +     nchecks=3D$((nchecks + 1))
> > +     if test "$status" -eq 0 && test "$actual" =3D "$expected" &&
> > +        { test "$expected" =3D pass || grep -Eq "$pattern" "$dir/conso=
le.log.diags"; }
> > +     then
> > +             echo "ok $nchecks - $name"
> > +     else
> > +             echo "not ok $nchecks - $name (parser exit $status, $actu=
al, expected $expected)"
> > +             cat "$dir/output"
> > +             if test -f "$dir/console.log.diags"
> > +             then
> > +                     cat "$dir/console.log.diags"
> > +             fi
> > +             nfailed=3D$((nfailed + 1))
> > +     fi
> > +}
> > +
> > +check legacy-progress pass < <(stats 106 ''; stats 107 '')
> > +check legacy-stall fail 'GP HANG' < <(stats 106 ''; stats 106 '')
> > +check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
> > +check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken =
'')
> > +check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats=
 1 '')
> > +
> > +echo "1..$nchecks"
> > +test "$nfailed" -eq 0
> > --
> > 2.43.0
> >
