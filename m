Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796729759;
	b=OO20M7mz/1uLY5pb301T0sYk+Xc9EzUObiz/uzah5p8R316+QFxOAjUezYGsoggPwSb9
	 SsSSfr83i8unDQXbglKqam4mupyGMjPiqrDRR8Ch/BdYAg6nef8xaBmbeFGq+m54sHCN7
	 +iX+kajZFgUaESA6GZFydx+FsWyQK8uaQADwE2ghcETzRRri0KDO/85XqhSrxGAuZN5ep
	 BVYdI1r7oDuRzYprMv5Fulu/74SE5HI+2KltfkUizQc2OPkIZ+BvzBKnHQjK3Qt/D1A5I
	 jgF6BoieIhHak0awjMg8t41WEFQh6kI/Gi166sJfo2GaFhZ656jG22wOw1FI9yHDlLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=NCvmZcLa5ma7rBLCVXFRsHO0HqIV1Zwt4pLOvP1t23k=;
	b=Icyu6VYML+8QU+7jmJAruf69B4q6Nikf9JNTpiN/O1gMexL/1l9UtX/3SrDzYK7r76lG
	 paGJzZ0g4fVs441T/v+dGWoIzrW5I13kIfFQgH3lMMp4uScq1yD4b4zAM1UzzGljME5QN
	 Vn5W8ke08BLe8tVSC0NwTkrd3h7bPzWcBEaB8WEOcfuSLjDwf1kF+It9We8ZFtP8JtEou
	 4AJfPqHAKniEDTYClSNL7V1xlZfvEjBuAFIIig8FiafJBv5Ghh2rJLRlWuUDlCotxuxdI
	 53pOSn2LXaYOHmtAQJGB6RFvU7RrKC8K8tYdd6h3YdQ8Fo6GoROyHeNTwbXOo7azT6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vq5lQHue;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D642D606A684
	for <kernelci@lists.linux.dev>; Tue,  8 Dec 2026 11:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D642D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vq5lQHue
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55b8cd4e2abso42920431cf.1
        for <kernelci@lists.linux.dev>; Tue, 08 Dec 2026 03:35:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796729758; cv=none;
        d=google.com; s=arc-20260327;
        b=Xvf9Vjp17lzG81uGo0ys31jLdFnZOd9xZDAFjrRfFOd0YX1t3X4dPywpGkWZ8F6IOx
         hHhe531Jg6m5F4/owotd3INiFsSR1hI6I+D9BHB9suwG4p1XJu5R/o/yDhfHGiySWAsf
         QqhyoRML9zu/YIDiZcMed5FAcbtI/Zlo+quRw732+oJmIezocaAOxWDyQ6MLFkWSSr0V
         ZZRUoOD0Whlvsp1fUyWPr2UIlM2nUZkRHw2uc8Omf86c5BYRPjeysUzQ9FutJB9a0AXV
         8ds+xTVFhHNPkwpJGm6jVwD2BEaJPXYt58YzZBBNg7C9mechXXomK6lGBgzRUxdDywUh
         pn4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NCvmZcLa5ma7rBLCVXFRsHO0HqIV1Zwt4pLOvP1t23k=;
        fh=ezndLHwijqIrdWC+i4ijINiB2bBpBu1uNB8npbmG6WI=;
        b=LzABh5d1LGTAdQR11tyZb+AGlxcR6AjMMQiiM3aukaAA/5spZBeymR/Qv/BTddvKy+
         1cqnXaD2Fm/e2MmAf77IY1nUgbk1vp4j7ZBOm6P1GjIJURKefc+oNS/P2jJGHJxvS2WT
         y/zkzs2pR1I8b3ZVs5l6K2dip36WUb2iWX1EP4r5LMdH781su+JMa4lQiaol7hf5f+pm
         ropfmDAcDL5MzpJ4jgb4yzGx5TYcPbsBZaEgirtyJlA3FiXjeAQIbG0mU5QkLVw4Sgwi
         KXoyCHQHPrRK+SmzHT1vpAX4Y19JoSt76UjOYniYM3cZvuAwhruco27lKqHadmAzc4JC
         eTmg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796729758; x=1797334558; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NCvmZcLa5ma7rBLCVXFRsHO0HqIV1Zwt4pLOvP1t23k=;
        b=vq5lQHueJAsnzC1CPf/lkdtengJmTbzqhBI7daY3d0J38LPYoLXS5vh5kTnLTYrEo7
         v+X11QG+tmPE9AsOdUHfIz0VvvXrj6yjAc4zmkWemC/bypALMD/6DYGAwvCytnvWuYaD
         Q2/gZ7k1iIpjb1EvVM0XC4APKFqtXGrA8MRebOawJG0ijQUOnY+HVV9lfmD/Cxk5GIrS
         JqBewJiO9HwLaPFamA7+6/OC75+6dRYFAcp0ZBWYsNg7RjZ0itdwxaxfJtB8+VbSWTLO
         GXpYC/XW7z9X5F+P46iTaCgPbxQURy/5bCLGXK+IEtt3aNZau4IcBIIp0i7vVItVjeUY
         Emlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729758; x=1797334558;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NCvmZcLa5ma7rBLCVXFRsHO0HqIV1Zwt4pLOvP1t23k=;
        b=mcmxxB1UDwGlCua98Zn4nsb6oQ87ojqUHz25E8iNrlafy3Xmz171MZIEgnHO5+rScP
         fsSp0soTAUhSguNgjJ9h0l/UKk9B/VXrN8e2px8nZV1W5tULqZXRQ68MaMPb1+f4uNt2
         jWN4Mw2Qx+iuxt1ZypTf1jQdQo9SstPdZNFWIJsupJCDBDV+087pul7pHeZ1GRW018yf
         /YNvPBhQnJpcGfyzFC3nZuOLEmraNLKx+16YZI+n3YMIbvvej79kD7iEXrj739PzpsNy
         IU7j1YTu7fU9ZwmZ13LmI3rZV0PoFgr4OlxLIIir/U2ZRtlIz/KFwcH7e/lfJMo+mqNx
         68Pw==
X-Gm-Message-State: APuU4Z/i8bdsdy3PyvWJcCNqBBgKrluz9iOGYVFQqlC+FI2Sijqp3Z23
	P78RyG+3efYv8WFNW5iQ5M9F+E6tCuMzrJMLdGimd4ZXA2kUjzbCjyMR+NpmnY2qWC4YyfPfXMk
	FK4ttQlzPmFfuYHeRZipafu1UqkOtLK2nTIJerTXlXs64X+ghZI4=
X-Gm-Gg: AZFdTZco8Tn8XRngidIDAG8pTOzXKulMP9p7qruklWlPgS36PnG0GBKwtTEbhlgyWZd
	NuCJn1DRFF/MbWUaz6y4JvfzgFo/03VWuij+L2l+638dZEJ/c7PG8Kruuob83ijESDpRPLDyDzT
	tA1/Cxyt/ty5XlLi8xKqLd2d0KfVXeU/EgD98QT+FIvFwyyBVXZ5mH3SiCrXl5bEq4K5cwQSXsS
	2EygPMA0JJWsXVU1Xx7I5EVEfAptvaGXvAsx5czy8PcKOphId45p6A5CA4vQFAuq5ZcqumKtXKq
	848cyGkemrxTz9y6TVefrMf1fvT9MJjr+OcICwnToWKJ1giFF3gsWXfzqyCes8tzeck8SsC5GRB
	DG0NT53uZQ1V9UEvekUGZeJoYobh19i5z5Pvv90Z4K+gyTM2cM9YW7o7SeJcwyZNwD8DABIO9GE
	b/pHgIWfMOoSBoTaUYpzB7WyI986v7iiR72sxUK+q6qpxRPhUc6tVQt3znemw+ZhokWfjRMXkG2
	DhAw1FH1DyYO02JgynMcd50aVrwwfCaCl9tOAz9Lzr63qVBSK2B
X-Received: by 2002:ac8:5e51:0:b0:55d:2caf:ae7c with SMTP id
 d75a77b69052e-55e389743a8mr204977141cf.19.1796729757647; Tue, 08 Dec 2026
 03:35:57 -0800 (PST)
X-Mailing-List: kernelci@lists.linux.dev
List-Id: <kernelci.lists.linux.dev>
List-Post: <mailto:kernelci@lists.linux.dev>
List-Help: <mailto:kernelci+help@lists.linux.dev>
List-Subscribe: <mailto:kernelci+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernelci+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernelci+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179669705250.774863.9125163998941440313@52d83ede7c60> <20261208112420.Jg-uAaAU@linutronix.de>
In-Reply-To: <20261208112420.Jg-uAaAU@linutronix.de>
From: Ben Copeland <ben.copeland@linaro.org>
Date: Tue, 8 Dec 2026 11:35:46 +0000
X-Gm-Features: Aa3M54rELP62hw6UgHXeXb6P2VBeUmKuPEUqY2QEsWBjIthIXpY4iWgyhWHq5sA
Message-ID: <CAL0q8a6QGnipSDdJ3RmO+UuKS4PTrBUwm_gfarGdQn7cjFUXMQ@mail.gmail.com>
Subject: Re: [STATUS] stable-rt/v5.15-rt-next - bd7f1ebcb59fae8fdc6e8b966c645c2ab0aaded6
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: kernelci@lists.linux.dev, kernelci-results@groups.io, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 8 Dec 2026 at 11:24, Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
>
> On 2026-12-08 02:30:52 [-0000], KernelCI bot wrote:
> > Hello,
> >
> > Status summary for stable-rt/v5.15-rt-next
> >
> > Dashboard:
> > https://d.kernelci.org/c/stable-rt/v5.15-rt-next/bd7f1ebcb59fae8fdc6e8b=
966c645c2ab0aaded6/
> >
> > giturl: https://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable=
-rt.git
> > branch: v5.15-rt-next
> > commit hash: bd7f1ebcb59fae8fdc6e8b966c645c2ab0aaded6
> > origin: maestro
> > test start time: 2026-12-07 14:09:37.063000+00:00
> >
> > Builds:          25 =E2=9C=85    0 =E2=9D=8C    0 =E2=9A=A0=EF=B8=8F
> > Boots:           26 =E2=9C=85    0 =E2=9D=8C    0 =E2=9A=A0=EF=B8=8F
> > Tests:         2488 =E2=9C=85  123 =E2=9D=8C  134 =E2=9A=A0=EF=B8=8F
> >
> > ### POSSIBLE REGRESSIONS
> >
> > Hardware: rk3399-rock-pi-4b
> >   > Config: defconfig+preempt_rt
> >     - Architecture/compiler: arm64/gcc-14
> >       - rt-tests.rt-migrate-test
> >       last run: https://d.kernelci.org/test/maestro:6b16dec41849c4b872c=
12919
> >       history:  > =E2=9C=85  > =E2=9D=8C
> >
> >       - rt-tests.rt-migrate-test.rt-migrate-test
> >       last run: https://d.kernelci.org/test/maestro:6b16e1c41849c4b872c=
149e1
> >       history:  > =E2=9C=85  > =E2=9D=8C
>
> So it claims that it worked in the past but looking at the config
>         https://files.kernelci.org/kbuild-gcc-14-arm64-preempt_rt-6b16c4f=
c1849c4b872bfed24/.config
>
> There is no PREEMPT_RT enabled. The cyclictest values are also high.
> Looking at the build process and everything, it appears that this old
> kernel (v5.15) needs to disable KVM in order to enable PREEMPT_RT on
> ARM64. This should be also true for ARM. This has been "fixed" at some
> later point=E2=80=A6 But the older kernel have this restriction.

Thanks, Sebastian; yes, you are right good spot. I will put a PR up
now to disable KVM for these targets; it will be in our next
production release.

Ben

>
> Sebastian
>
