Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796426724;
	b=XB07piJqDIN70IDYWccuUD79Wgd+UqvLT0pzy+Y8FCb++mH/5I68lgKyZckzZN+NQA6K
	 1azEzf7/AZ+VnLSe9CMpOl47qWMPx5VEIOqIDOVBTDjVn+/qOjGQB/jjAC7bm/7xCKMAN
	 DxtPf5FlpBBNNc8PIxtvroYL70B0VThGoL3k+JhgHukqMTLl6wzquSYBiQrH+eVVJqhKU
	 hjWxiSj5qONJqcdlk3Fgycz1jE8bub9R34PCi196ZMgqMaNO+oG9mOIGMJrwHECInyBSB
	 lyLn5M+Wd6q/EgKXh7KIuqEbuLru1AkHGya+xQ9II+dE06dndCqzj3cVpkhj82r8q2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JLJmRrDw0woYsKOgu5L1P3sn2nrAIodGBlrewQGlNrE=;
	b=2GWOyB2r2KU4W1IB+NhClINyPp5pFl0L5sZFInxMom4ztobN4AonCnh6untQ/1fsHG5o
	 ncKinXHlypmr5VeDwxUZx+YlhSwPA7LZYKHrDs6eA1HQUdMWaIIejb7roRDhmLCExeKLq
	 dZ8KKco/LV9QIVu4L4f0RWMYEwHAdsDzyBfO6pEjFqvneUS4OAyLD+PxB7BREDpN+1HLy
	 ZVowYBQT3NUkYnehC6r1CRHKC3J5nNHJYpdUfH9EmGFn8rYlKBZDvpZETtPyVvZrFiHBP
	 cIrjgoCzl68mZoD+SMPecrEZzPSJBdeJLN9rF0eBvOqiF8FSyx2vf/byvlHn2wd+g/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GXgYhOmb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19155606A322
	for <kernelci@lists.linux.dev>; Fri,  4 Dec 2026 23:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19155606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GXgYhOmb
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921d2f3d65dso16254726d6.2
        for <kernelci@lists.linux.dev>; Fri, 04 Dec 2026 15:25:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796426723; cv=none;
        d=google.com; s=arc-20260327;
        b=N6FJmh8sHVAD0TPJPKZpPhQmNJ8rbOE8MLuS6xyZabRr1A8IL8yYJPfI24Tg4tK95i
         usuDmq8ndOkbewfmoH+TEG4XkSbbqZS5jl2RIy6AGh1PozU/WrOiRt0KjBFGrIvqnalX
         o/GYcQihdbQ87dloKPSLvS3UgRPEAgEiNTGbmNUwwl4Al0GslA2vBxbCnDbDWYYpdfi0
         vKcyZVBZoAtLBCrBsARHP4DSgqlQhJRKxfqDqzrsghrU8udT9a36dvHPAdaVDXgvENc6
         etwo8wNv46vxa/xjsP4GGO5IsZcRd0XswGTKKSm20gi46Fshr62ADkUKpT60rdsa3u3T
         3Lgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JLJmRrDw0woYsKOgu5L1P3sn2nrAIodGBlrewQGlNrE=;
        fh=EZkNP7A8AVLPm0I6nuFhpkuv/ZVqG0wvgrmJv93Pw1A=;
        b=QFDBwEqLUfb5cOZgPhwRiPQxKuhqMZfurD2almImvRjonhL2cweoMaVlK36IRyxsFT
         G1VEPQw5seeOrPjPU51IDwShWQ5+JEtxlxMU3UQXXbegrkmmaMrcOFmbSxUSHGsFSdcx
         Ef5u8VYXGpkWkR+NRgFbE9ffmt+I3AguY2TJh7xVSViwV/Vk5bhW2dliXLoIE1wuelic
         /KN3UZUQU0Spb431hsbK2gkZ5q8265ZMr8ux+4In6GBCp5mdLu3A5PpqkYQ3vK/KoPLg
         wbSP4RCFNMlI7z/GKy57rbvOl6fFIrY/YVJMF5wdyE5B1K7YWmZpo43qLHV908Hf9SgL
         82dQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796426723; x=1797031523; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLJmRrDw0woYsKOgu5L1P3sn2nrAIodGBlrewQGlNrE=;
        b=GXgYhOmbJiyh6oTVum7botot6VbY9kBwII7NekrFvlkLBUGtSnceJoOCxf3lU1iHTq
         ohtWI8C6hsnFmYdvVcI16EgtcRGuhLy+ZicYCrV1ejmL8X1ijpodnX2yrXaF9Fh2sRwt
         358i8xYaXM959C8cwz/3EqYmPq2dR3kU2xR+YB9Ur8277eLEsc2RC1smFqgZTCUxk6Vm
         NS6v0xTWqYuTpZhDuwFS9gajLrKg04sw4HC1sfVuRJxCyxkug4+D2no7h9nADMFmhR3G
         HgxK3y2yCKBZkaI2hLEDJaWk09vFIJfkQ71W76vthmMWkc6tdsGufnKhYNl8ZHXIJz9N
         caxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426723; x=1797031523;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLJmRrDw0woYsKOgu5L1P3sn2nrAIodGBlrewQGlNrE=;
        b=jIpMqreQqjuKPt2vWcaTswem5hvz5gXTk+hYBh5GKcwPAZVJPm90CJmWJ8X/raPmQp
         y+T3+VHE94RzOF84XNk+m0EBWZBR+pdqbBJ2Xl7aQyCSdbN+9qUeO15vLqceKUiAnHHc
         Y2g6ssQ2Vn0IAM6V2RmcG/V+cWnJ5L964zsRAsk7VBnJRX/l4v/HbJ7ozTaVNuwpA1Wi
         Vi9roRs+tu/b+5oBy1sr7JSGt3IUJ+08jql1vaTzHwySOEC5jHU9zMpOdhg4O9QSySf9
         GFxOls32ghXWBBkiq+KaCsOX5tvWX4MNibuY1YRCXa1U8ejiNFv8gH+QGf094vJYJ9PL
         PntA==
X-Forwarded-Encrypted: i=1; AL+hErEI8lxe6tEQRjKlOVQ7kTT+EgCHaWhPalnPZwJziKNVdbLRwtr3x3enjJKECrd5kZGwD/CQAoXvOg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHj9aPEYssVIxFtMg5RCy0jEyA7d/q6e9HRfVIitcBEg0sSi58W
	PScj6SJYATkqH31JzYXa6kNWtRjJdHlVimi2IT2R8N2563jtMv/gfxV3Dc11YzEj4DvJa7Qo3XT
	BWuC1X5+0JcYv57gwufOCvZeVec5RjZ5q20PTp/5q
X-Gm-Gg: AZFdTZepwJjVc8BYvlDy9016CmLfGuO60ANXKnyXBANhCDDof9JvOKuOCFho5dtelVv
	veedC6Apr6D/hxLy5NeTOg/qveU+yt3pUnve1Mg940FmQTub3N7pq7wUG4MU+/ac+v9Rf5le6Xk
	/9IGjFYBVEreOlj51pWhne5zHAJyP3WpOBNAmKbnnOgY213GjNv5rypRzy7xAKStVf/cK96OhDB
	ND2Yi042uzZvMNgFddDwA3yhGNPesavrANzWYwUR7rOku3YqgwqsOa0GKZPaq1oqtOkIEB5Mj4V
	4sYxY5VdESCanTMp/RnYql7yzDxrJPlooZCa0Esv1IQTVrHcHqB8b8alMinc1VT65sPIklehAx5
	juW7MzFlG6TOoWwMHfOkAg7vVDHXs3/b527s8DpLLV8/7u/U6oXnOXqWKx1ylwH7I6EXQ4Vf8qf
	jZCzigrDv0h5TJttD3A0vvihnjhV00JIN6yUw9r34n0xtlqGR1csHZAcCMj9p+ChY8bJ7CYAY3n
	Jm3oEyr8i5fspxG5qj0YDvZT0gwfrblvZ7//oC4v8++AfPkkylA7atzCZ8dpZT9vYlkppcuSA==
X-Received: by 2002:a05:6214:5886:b0:921:de91:baa4 with SMTP id
 6a1803df08f44-921e24680b8mr62240166d6.32.1796426722794; Fri, 04 Dec 2026
 15:25:22 -0800 (PST)
X-Mailing-List: kernelci@lists.linux.dev
List-Id: <kernelci.lists.linux.dev>
List-Post: <mailto:kernelci@lists.linux.dev>
List-Help: <mailto:kernelci+help@lists.linux.dev>
List-Subscribe: <mailto:kernelci+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernelci+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernelci+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAHRSSEx3vyonQonF0cXOvnFS4=nZh_G4yRgpf1EsMNnXDrdTsQ@mail.gmail.com>
 <CAHRSSEx21B9g1nO8izBf1aNesfKLj5DcHgHLd7txtZQaysptaw@mail.gmail.com>
 <CAHRSSEzYxAYwX8N+eLWjtJRpSTKi+CoMYnEDR74V7_K9Dok2Yg@mail.gmail.com>
 <CAHRSSEyKxA_CqzjJJRz=0GCz+0XeFj55DgWjw9CacTqzze7wzw@mail.gmail.com>
 <CAHRSSEw1sM5M8KoXAhgcQX8DHk2=WpncVStY0VLMXKQdBf6N9A@mail.gmail.com>
 <CA+73PDcdJmJ5HFsUBLXkN-pwcS7rRyi=9Bq1owFSUGsjogx5uA@mail.gmail.com> <CAHRSSExZ1QqhQqc2V9-XeFguCvMV1U0=dTdU7jLGwvBE=xZcxQ@mail.gmail.com>
In-Reply-To: <CAHRSSExZ1QqhQqc2V9-XeFguCvMV1U0=dTdU7jLGwvBE=xZcxQ@mail.gmail.com>
From: Ben Copeland <ben.copeland@linaro.org>
Date: Fri, 4 Dec 2026 23:25:09 +0000
X-Gm-Features: Aa3M54pjNibJReyJ7lZ58Ji_mmrDYXm4MayrY31YZvDwMT2HjNZcZzm07gLrYXg
Message-ID: <CAL0q8a5b9Ga83b-i7=Ojt8+ZsbT6EWozymC3ZO1TjLxDVKDOcQ@mail.gmail.com>
Subject: Re: please add android18-7.3
To: Todd Kjos <tkjos@google.com>
Cc: Betty Zhou <bettyzhou@google.com>, kernelci@lists.linux.dev, 
	Tiffany Yang <ynaffit@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Todd,

Hope all is well :).

No problem. I have put up a PR:
https://github.com/kernelci/kernelci-pipeline/pull/1713

Will let it run in staging first; then Denys or I will push it through
to production.

I also noticed we don't have android16-6.12-lts, android17-6.18-lts or
android11-5.4-lts, and we still build android11-5.4 and android12-5.4.
Do you want any of these added/cleaned up?

Regards

Ben

On Fri, 4 Dec 2026 at 23:04, Todd Kjos <tkjos@google.com> wrote:
>
> Betty, This is unrelated to our internal testing. It is the
> kernelci.org testing. See dashboard at
> https://dashboard.kernelci.org/tree?ls=3D20&ts=3Dandroid
>
> On Fri, Dec 4, 2026 at 2:50=E2=80=AFPM Betty Zhou <bettyzhou@google.com> =
wrote:
> >
> > With kernel-pixel-android18-gs-pixel-7.3 on, we should be able to add t=
ests now.
> >
> > On Fri, Dec 4, 2026 at 2:36=E2=80=AFPM Todd Kjos <tkjos@google.com> wro=
te:
> >>
> >> [Trying again in plain text mode]
> >>
> >> Please add the new android18-7.3 branch to kernelci testing:
> >>
> >> repo: https://android.googlesource.com/kernel/common
> >> branch: android18-7.3
> >
> >
> >
> > --
> > Betty
>
