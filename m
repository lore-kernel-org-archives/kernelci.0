Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796425475;
	b=b81DE7JPf+IJmdOoWaIFhK3LI72qw3jdnaV4/6oiDFi9fjgu+X3CA3fxgFIIJOu2zWy0
	 XylpRlbaBwDtdz9ZfugFkJEB84th6IO3wdQpzUJ4ViloLXU4GAHt7JFTrsTxvCdksZXCg
	 U/Aidp15FLY/0kR8HisL+S7t5FR1gspqgFEZ3zdioJ9oagviMNCT+K60sOynIVz94Z0xl
	 WEkPX3183QKQYY344T+nBK4TiP+VsImd3wQCeNKEuII8HydePwk2/5Hy6a+xBF56BnEhC
	 WoljkZ4NPm4yIjDqyyFJHlhDMugkzf1E2KvK9n0AeTzsEN1E3nwAp5fE8mn5RMj58xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z3p0hnE9F3CNJb9vGnBixFXodN8NkTp5+JGSP05Sd1E=;
	b=i0ILZkBt7Zgsq+E8w78qZoMU2awVVKJHYAGQrepj23LeD8KxySQ/cdleNamxOl1Db6Po
	 i3Lg+O+ubX3ixbJsthHhN7CiHDSIEG5ZHb3aXlaBNGVt+wMUkrik2WjfxBjpJ0vZX0UAP
	 G+oy5H11dK6QMAA5JHzt14a5EhP0tx2klyScSmr7PROTxAmW61E1FsDNBl3ksCEtihs9I
	 0no3PXInqpHPoTmD8k9ik275y5PJdUpQB5LImI7QKnuRZO8SdKLv5+ZwjSs3+D6D0QO+2
	 IvlZjnlQJVdwnQjaTRcysmdiTbqGO9UGuDDj5HMFBAYYNAMLVoKml6oVLVO7XRnHmnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bEtlljyM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D5A606A322
	for <kernelci@lists.linux.dev>; Fri,  4 Dec 2026 23:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D5A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bEtlljyM
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7cc53938a8fso1091445137.2
        for <kernelci@lists.linux.dev>; Fri, 04 Dec 2026 15:04:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796425474; cv=none;
        d=google.com; s=arc-20260327;
        b=TfR3jjJIgiMHaMD6zhOG2QQfJragG3WPONRdVgNE7JENUg6rT4KWUdh24ZUchElOu1
         mDXTbaeIAydzz/SCAMEE3GSfI9tEk2F0VvUTaXO7HpdW7JJn+ZvciMd06O1fqpkXteI6
         edUOWCQ11OUSFICPYHfSNIOAJraf4RlBUqe5R1WcZvVqP54dgZh6tM1SUIKPI71oHhpL
         YJm2Ov7ogByPUj9O+LK5/d75BqlZ2R6Indr7904wXGc8Vrx82WeHD8SA/nsDSaQ7G8Nt
         N/aM/FFvHbo+xfifJtHiKFACHhFKsGRx9fE96UB5OEegVcWxsf5op92f5FcM3N4Au6hf
         ZWOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z3p0hnE9F3CNJb9vGnBixFXodN8NkTp5+JGSP05Sd1E=;
        fh=jv2PdvLeINpSMqoU9LqDesrSoyUomYM1ThoWPE+hhfc=;
        b=gBWXxrhI/eG04DABOyHFs3yRLVWva5HCt+AuKriHFHD+urrd9P7kRwrFFmen92RrNs
         +33tUghMYuFG/v/FLh8rRceNZj/Vv/8UU/wifYeVNyXW808ofyl+qT/hwySf0mmZ53t/
         s5kCfR6G9WAQz3ku7kMFcAdeBTebxl70qanSixit1hm23m7086R7rwqtz86udLssh75t
         JTquQRD9barjkhskqlOGu2JYudlkwLQN55bx1sUyzCJmOg3kYvSu3F6+DphkALw1Fbas
         AQm4t6BdfSgrk1nh0OdXoTMeTZJx6ARETy4akqAS8bvT0QESgYNrC8fmzCGx6WTWxTtO
         dkQg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796425474; x=1797030274; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z3p0hnE9F3CNJb9vGnBixFXodN8NkTp5+JGSP05Sd1E=;
        b=bEtlljyMaXDd0ei8jFc4ZhXhjAGdVrQ1OV6HfOv7wD49kdARcxWg176ORzhRpgVyKg
         KznuyWij3oMiEpRLI1tWy/a1r+gDbz1kxghozm1p9cLoevasAlxsXBtSKhnyNEQrocw8
         PUYwPN0UyTOxpoYr9yrZhArPjXLPccXRvuADK8w04HgBBRXMYlIrUjD/lUyDyV1JTgoa
         iblyyZizUOeKNoQN7HNA5omZBP7MwaSDSWSbb9APLJJPZx3zqW5f+VrP7W2B/JaM3Gqb
         R0zKFaG6Bg82YAezhhIdbcq0zVMVnUk2QgMbZeza8gU4KDGiVpJ5Tk3Ry3ekA0rIq5lQ
         djKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425474; x=1797030274;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z3p0hnE9F3CNJb9vGnBixFXodN8NkTp5+JGSP05Sd1E=;
        b=FWYvwMJM+muycm7akyN1DuTU5HaR+r1HOlMUHY3u0dRBsnVkeOjDMJBMVC5nBw0G3u
         HPzZEbBtJd+eW7wBCkFCijigX29Kttrg/pyCNEUGxO+MY8msk0P6ssBhZLE1GvGY2iUM
         pR91oxTpKPFid/8UduOxGeC+CXevSqwH0rIGJgXe8W6NyuxNAsU6vb5j8O679bAz5Ndl
         v72S+1gEOyOFXXir7FwG0Hbw9RrFd6VB+A9HEsC2hnJQTHBvNd0tJzbo7QKrsoXi8FBa
         fzHdYfWqkOjygyBosh/XTdI8cLbJq8y3K1ALDwW6TuIctoF2PAoPtAD+DetiRizIKMYo
         GTow==
X-Gm-Message-State: APuU4Z+vb0a3wIILZdSH6nm+D6KBJSflI53do5BDBJ04DfQ+CwyrtF2G
	ujVRGqLLG3OHgKIKallrAXRdrj2owG+L6PmaKbOdogvNuZ6I4HYxDEVkAAmlAkkh/IB8GSNDVg8
	rqXh7i1S/4EQqKCoxf8FElFk7vfASwLWYGdDi8NfEBLLvU/3alNDw5HCH9qY=
X-Gm-Gg: AZFdTZfTdvMeyhCFeuQBDhUzHroOVee2kpz2rMRLuJ4ba8nJuMmvfnQsTFwu6TT+TGG
	v6DpMtvuuHZjfb7udFfx+oZvIIQ5uHEkRmks1vtFGl7vLTLT+qYBa8RzIRTYjekvkeJrlrWrmtu
	t0Ppe7msdFdHHONCbMxFkAv1elIPlK9uheBuha+2eC3+MpvqYWqwU4C+BVNOgNzxF8tEe64GPOl
	CCZ1tT5/Kwqz1M1thesnAs3Cp0HV6/9rW7QxGL/TGcjRixOsG97qrSZisXAZsW3UL3YrkT7zrKD
	0Abb0j/zc/G6ahJ11DHg2pumCa74WzqeQ42FLc4/9hKV6LJDmC37F/5UaF/iALgNbJlTS1YTfoL
	g6mLd2/bXAdE5LLjK1BXwF4mM47eMEhGg6sL4QMh+YGrkPDG+h3CNOpzH4I/Tipu8cchgapqrUq
	MZK9kYgSGtoukZKfNScE/GJO3N1UQ2UsHAsxOl0/TCouFnNYCaPzHyOmEbN0U9sHssusWOQSqB7
	Aptteb7ySnHtto1nQ==
X-Received: by 2002:a05:6102:418d:b0:7d8:7198:9ff with SMTP id
 ada2fe7eead31-7daec543605mr3447622137.5.1796425473500; Fri, 04 Dec 2026
 15:04:33 -0800 (PST)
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
 <CAHRSSEw1sM5M8KoXAhgcQX8DHk2=WpncVStY0VLMXKQdBf6N9A@mail.gmail.com> <CA+73PDcdJmJ5HFsUBLXkN-pwcS7rRyi=9Bq1owFSUGsjogx5uA@mail.gmail.com>
In-Reply-To: <CA+73PDcdJmJ5HFsUBLXkN-pwcS7rRyi=9Bq1owFSUGsjogx5uA@mail.gmail.com>
From: Todd Kjos <tkjos@google.com>
Date: Fri, 4 Dec 2026 15:04:21 -0800
X-Gm-Features: Aa3M54qxQyFgk7MhtExZQlTBMG0TmxXedU2SGJ5gq2o5zPWpG07-nCkUtyffTEQ
Message-ID: <CAHRSSExZ1QqhQqc2V9-XeFguCvMV1U0=dTdU7jLGwvBE=xZcxQ@mail.gmail.com>
Subject: Re: please add android18-7.3
To: Betty Zhou <bettyzhou@google.com>
Cc: kernelci@lists.linux.dev, Tiffany Yang <ynaffit@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Betty, This is unrelated to our internal testing. It is the
kernelci.org testing. See dashboard at
https://dashboard.kernelci.org/tree?ls=3D20&ts=3Dandroid

On Fri, Dec 4, 2026 at 2:50=E2=80=AFPM Betty Zhou <bettyzhou@google.com> wr=
ote:
>
> With kernel-pixel-android18-gs-pixel-7.3 on, we should be able to add tes=
ts now.
>
> On Fri, Dec 4, 2026 at 2:36=E2=80=AFPM Todd Kjos <tkjos@google.com> wrote=
:
>>
>> [Trying again in plain text mode]
>>
>> Please add the new android18-7.3 branch to kernelci testing:
>>
>> repo: https://android.googlesource.com/kernel/common
>> branch: android18-7.3
>
>
>
> --
> Betty
