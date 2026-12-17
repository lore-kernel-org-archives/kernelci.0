Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797466633;
	b=eVs7TUXRw+8L789r8CO4q+QA+oNP5Zw48mymoEQa83Inpiugjg8qm3ozZZ3XrMewv1Rj
	 oCy0U/Ckgwd8hybx7fHQGhCxxQCUK7PYXgO1oJIMR66MJz8VRa8n7mGY7D3YU3HVQY+ZG
	 ufENjIT7wD3EROtXkA3EhPAmiHkc+GYopsJUymSDPmV7TzGfrMSjFNV+CnFn3MxJroR4V
	 nuy6Tvq97voojOHhf304tCJ+xx1pjIGTwwJ+O2RXuKxvQe6sTXCi7YWVs7wwGpxNVKZCd
	 UZ30xIm2yGzSoikfBEAprGnO6aDGgm+tt+PfuvILrd1Jb34TGqRFwVQHyCsmtLbxchw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8UbfyFJdu5CIcKbRnmXFZaQBdV7ufJlvkz+0C+JGvdA=;
	b=WrgynrG/U+LKqTzzEvyKRwCdsufIfum8oIyKlnJUHUO/6yxPq6gefNMradeKytm4TQej
	 2T3KIt48wAmuNzv+BoReZNRa0frCfquZ62C0P3N9/IGaf8Vl6/g7zK85HTXDOUNcuEnVt
	 tgmSceTMsS3DkZzAodx1O3yevZ+KD/MpYkpsnKyxhAmF/8Ey9ZhdCV0dVAP0EAWu5r4RB
	 FtUuV7g/XwUM3JNSuLpmE5uwNCD3kYbm322bI7slXAav6WXrrAjZneSOQmQFE/ORIN7C2
	 R8p7UU8y+JW0GIJouAdsmk15kxRea+u3QRG38aM7ovpQrTcRmcdmSFKkaRtxs6n/mxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EYFfNCg0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330A0606A31D
	for <kernelci@lists.linux.dev>; Thu, 17 Dec 2026 00:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EYFfNCg0
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f4f5bf835dso1558755ad.1
        for <kernelci@lists.linux.dev>; Wed, 16 Dec 2026 16:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797466632; cv=none;
        d=google.com; s=arc-20260327;
        b=Lpb7o3shGmG3bmS2riJfqgY+ie/d6xhnY+gkWQp7e1ahf6O1es4PZgtAFMnX9YAzeq
         WnfQ5U0N2DejcPPuNzNH7dDU4+7lMTx1hGsEZUS2MkwkbOlTRLrvhah+nulXutK/T+IJ
         DFuAnGeAxucXr1G07DoWfJ/gfZo07QUMzQaBXQtMaaj/jLQiyrN6UsGIUZWeoVyLBioj
         xzjsmDUaM3RzC3vHQxxhoTCjdyz1JbAcR3O9BwY4troUJz/b983DVCFCboR1N71lNiim
         /Yfey06Ng5AeapukunATKXqYCbb6tmEIkn6WXp+AYCUQ7nm66XOPSzPdkuiOMdl5gD0v
         ITAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8UbfyFJdu5CIcKbRnmXFZaQBdV7ufJlvkz+0C+JGvdA=;
        fh=d2cAdEaW8OIh/lysUMwEfbQLf4zSZw8RbKEj5SsYlDk=;
        b=L+SseIyGkvfJYT7kCDKc446ywcs4X1PjMPVLbkFh2mRFvvGSs/HSxQhU4xAmIGzK6P
         h6xVne6b9h3mTNcYRYW2gjkczMSyV23QYW+yKRArdawlT26BKuiZ0oBfts2/Mo4/NDL+
         9qzIGTcFRCGDkbk65QgwJcUNwzXuqMF+KvVt+JEoYwqB/i11EZ/soTi+vX/dxTaELA8Q
         go7SaKA2Q5lT2o3bZ0NnL2xtkveTV8OLpYhw/AiAtZRewRzHaJxdyNL49Q6j7cyzm33N
         an3uKCgZ2rupZLYUbHciLB3N7CNeRlInKDxH6EjiYgeGJbNHocE6/fj0di8QP/WVLF6K
         viOQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797466632; x=1798071432; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8UbfyFJdu5CIcKbRnmXFZaQBdV7ufJlvkz+0C+JGvdA=;
        b=EYFfNCg0f+NJyEW/jARNuoOK9p2YA6PahWAUn5n2ttI40IQlp7WFvhzIYwzaTCpAgq
         45MOSx69xDbTk+7iFycWc2Yh+fh2Ep3s0xSoUjLH7scKdWhoVexpg72mGDFJZS10Tcdf
         MfW7+ugrmU3yEjpkEjgE/8aM1vBPD8rOQnCeqhqVyvj25ayHRSg4gqKG8TXZpEuaG/To
         Q5QM3z3in4OnH2K14h/aCAe1ytnD6+Et1yzFJf8dQfWBr6bJqQD9OgkytINtWBlfSrDj
         snSzwP2UMYItZIJh7tc0sSWez+Uv9wmIlFj4StrML5G6fLBl7gXlms+ftNrkSeSM83+Z
         qL5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466632; x=1798071432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8UbfyFJdu5CIcKbRnmXFZaQBdV7ufJlvkz+0C+JGvdA=;
        b=NfjDboyrVweMndbZnRTwrkDBJMhFCRVk/Su3CUKUUYXacg5jS4r+nQfMUkC+lPONWf
         ayomKge6xsmTjcdVWZNIXEn15P7h8y3l+Ryki1VsmZwqrKnnjUeFQwIVoqiWw6CKfLuh
         9f4RnobgUc07aBQJohmCUGvOorZC8bh4hf5J5ashnsuX1reTFSLL0xFbhDFIfDKDxc5v
         3j6COdDfJ8LV9Ydvo3672qstBB/Gpq/eotqbxGc0Ir1QniqQVu6RV2JgWb0FYNt3rjTA
         GlLajwQshZGisUB+j7xG5hBiJ8srlET4FYRnQ9HPip4qszt0H/b+iVWaw89uHm9LdTs7
         sCqg==
X-Forwarded-Encrypted: i=1; AL+hErEoHqDscmNw5lhI02vG+Z01wJQgxbrvuU2UnztDMGWjKCmXIu2C9T1+CHmivzYRqJtYAx32Q/Mtfw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG7l3rPlWTCHG3PjCHMTNNpzwiyXGE/oW0DNxXLiNmCQBFvMNyR
	9TcxOubyDLKxG++QUkpIhwOPSnxVGeAmge+IjcqQGlgfHsSkkPpV9+GA/9hr+l5d+KhjLaF+LkS
	I3whhoZBNMNo5RSGJS3In+7t0qxBt+pl/iFdv0Rbo
X-Gm-Gg: AZFdTZfvAotW/vY3efrduvZOwozPNgMapLUbuPGTFIztwqGWCb1EKun/LoGKwEuBm6I
	4ZdADOZHXaKMqQ1vjpHZy8ei4l4yhr4iYlgUmuzqEgRnJehR37VxcsFvZadwjGost5mIqcFnS+k
	69v8I5pEK9RjGxyWOXhNsQEVaoD8J6ZIJK6v66iy4gVEQ7OUD4tNss2T2GAmQWzz88HFIMmB7Ae
	P5fGF7VjNMsm4T2BZPsbN3+4XnIrBLVP+rfsVr9wm2PI1/UFy53zSI+mV2bg5VUcR0VwGGtBWPj
	gIEivjrB++uFMrp6kS5sLzhg+WsNE0JyZMsF/Nywf3r98kpTt7SbGr+cCwg38jWXmSgYJ0PT/gT
	XW8G5Qssgeu/4DEjNOAEpYapR7vNz2cFRmSwtx5LmV/rRu4iDoBnCMjbm2e+0an5cZmNkOGTKQa
	f/7IcYyHbi4x1gSGxEQfPhqqQe/TSRnePlFXPShiVu/2U11oXo9lAuGqw2JOlpffNu/uOAtGU9p
	B9m80OoD91VPuu+Uxy7/Gp+Xk1FfNzigo/DRr0171Gwyxq3tNMzwnowFgkq/i38HIQ0pUHGXw==
X-Received: by 2002:a17:903:1210:b0:2f0:4dea:d2b9 with SMTP id
 d9443c01a7336-2f548a30cb8mr1527915ad.28.1797466632368; Wed, 16 Dec 2026
 16:17:12 -0800 (PST)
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
 <CA+73PDcdJmJ5HFsUBLXkN-pwcS7rRyi=9Bq1owFSUGsjogx5uA@mail.gmail.com>
 <CAHRSSExZ1QqhQqc2V9-XeFguCvMV1U0=dTdU7jLGwvBE=xZcxQ@mail.gmail.com>
 <CAL0q8a5b9Ga83b-i7=Ojt8+ZsbT6EWozymC3ZO1TjLxDVKDOcQ@mail.gmail.com>
 <CAHRSSEzo--u6HennPa-woTWFYBuBSd0bVrDmakj98xn9kQE-NA@mail.gmail.com>
 <CAHRSSEwL=rna8=-b95+OZQPmpaxfyaSHPo+Vmd4SKPjOK8gdjg@mail.gmail.com> <CAL0q8a6R=vhkZRcFMRm2jHBB5a36Ws8d+967DPUyEfBLK5QoMA@mail.gmail.com>
In-Reply-To: <CAL0q8a6R=vhkZRcFMRm2jHBB5a36Ws8d+967DPUyEfBLK5QoMA@mail.gmail.com>
From: Ben Copeland <ben.copeland@linaro.org>
Date: Thu, 17 Dec 2026 00:16:59 +0000
X-Gm-Features: Aa3M54qinN13eWCQnZ1tOmI71chxTsxrJE5pc6wD9hEVm24aoCTKHciGeHZyp0E
Message-ID: <CAL0q8a7i+dBHAPxUYE4=zQ7sK0nzA6pva_XybFVSzgwtOphxmQ@mail.gmail.com>
Subject: Re: please add android18-7.3
To: Todd Kjos <tkjos@google.com>
Cc: Betty Zhou <bettyzhou@google.com>, kernelci@lists.linux.dev, 
	Tiffany Yang <ynaffit@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 17 Dec 2026 at 00:14, Ben Copeland <ben.copeland@linaro.org> wrote:
>
>
>
> On Wed, 16 Dec 2026 at 23:35, Todd Kjos <tkjos@google.com> wrote:
>>
>> On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Todd Kjos <tkjos@google.com> wrot=
e:
>> >
>> > Thanks Ben!
>> >
>> > On Fri, Dec 4, 2026 at 3:25=E2=80=AFPM Ben Copeland <ben.copeland@lina=
ro.org> wrote:
>> > >
>> > > Hello Todd,
>> > >
>> > > Hope all is well :).
>> > >
>> > > No problem. I have put up a PR:
>> > > https://github.com/kernelci/kernelci-pipeline/pull/1713
>> > >
>> > > Will let it run in staging first; then Denys or I will push it throu=
gh
>> > > to production.
>> > >
>> > > I also noticed we don't have android16-6.12-lts, android17-6.18-lts =
or
>> > > android11-5.4-lts, and we still build android11-5.4 and android12-5.=
4.
>> > > Do you want any of these added/cleaned up?
>>
>> Yes, please add the -lts branches. You can stop building all 5.4 now.
>> In March, you can drop all 5.10 kernels.
>
>
> Sounds good! Just raised a PR for this and will follow up around March fo=
r 5.10.
>
> Ben

+ sending to list (wasn't in plain text mode!)

>
>>
>>
>> > >
>> > > Regards
>> > >
>> > > Ben
>> > >
>> > > On Fri, 4 Dec 2026 at 23:04, Todd Kjos <tkjos@google.com> wrote:
>> > > >
>> > > > Betty, This is unrelated to our internal testing. It is the
>> > > > kernelci.org testing. See dashboard at
>> > > > https://dashboard.kernelci.org/tree?ls=3D20&ts=3Dandroid
>> > > >
>> > > > On Fri, Dec 4, 2026 at 2:50=E2=80=AFPM Betty Zhou <bettyzhou@googl=
e.com> wrote:
>> > > > >
>> > > > > With kernel-pixel-android18-gs-pixel-7.3 on, we should be able t=
o add tests now.
>> > > > >
>> > > > > On Fri, Dec 4, 2026 at 2:36=E2=80=AFPM Todd Kjos <tkjos@google.c=
om> wrote:
>> > > > >>
>> > > > >> [Trying again in plain text mode]
>> > > > >>
>> > > > >> Please add the new android18-7.3 branch to kernelci testing:
>> > > > >>
>> > > > >> repo: https://android.googlesource.com/kernel/common
>> > > > >> branch: android18-7.3
>> > > > >
>> > > > >
>> > > > >
>> > > > > --
>> > > > > Betty
>> > > >
