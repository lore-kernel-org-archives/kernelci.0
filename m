Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851192;
	b=p+yqzuKOhIyM7LGgmfaBIuDxVqYNPxIhCQOYndJ22xJdutkXa3PilCZTryziBD/U6m6k
	 Q74mc73Pri9ToA8iwwGdNKTMKCJCzMKNkhgkjoG8YhdQWkaUjvLk5kkdyh3i2eTuDTirv
	 9LggZ7W8isEDmXz/T4WG/N8GfRhVCUF7VkQki4uMOsf+CkdQFxqGstBdSgm2HkcXc1ZsA
	 8IEow4vGQtyJGarOkqEwnSSkbe1jqX33qpGK8aXkljHrpR3y/JyIYJOk+8pZhBzLDSv/v
	 sKJdlivyzLhnBMam9XwrgIARgeqpytakvk4+pfjONfn6cT9ajZp3NK9gq17kCqKMCVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TTrsdJCnO6Fc2zC5tklucOJzMXUYjyYd2Mkx6c6wtTc=;
	b=keSD7QOTKI0V33mgJ3Ouk6HNCB5aAAjANu5zCQfNDj5Vki2XdLzdL557+Pu9BwxlggIj
	 ICCA3sFU+4OT4AVxNkg8zcXAp4H8RYkMydzao3t/oJJXCsrao8QVn+pQc83KQhYa9QtUA
	 bRtmkZ8R7/0STkTS32u+7DTekD2umJvq7m+vUKd1/S4G0iogNTnMURmyI504HlvhFBg99
	 zjt+ExJGM7QAg0Q10j7NiAMRBG8tNiy1KybN3Kp3sci9tdClDdR3Xi33OypCWY8Zo3Don
	 v8tUfzh6ma10Yus2+ZTuBFMZ6W3OSmqAk1J7dk7lmJOkFaWmF6+YX+p4HMzx5DyN+Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=profusion.mobi;
	spf=pass smtp.mailfrom=profusion.mobi;
	dkim=pass header.d=profusion-mobi.20260707.gappssmtp.com header.i=@profusion-mobi.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o86nWsh4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A17F606A31A
	for <kernelci@lists.linux.dev>; Wed,  9 Dec 2026 21:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A17F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=profusion.mobi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=profusion.mobi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=profusion-mobi.20260707.gappssmtp.com header.i=@profusion-mobi.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o86nWsh4
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55725f83eeso176884566b.0
        for <kernelci@lists.linux.dev>; Wed, 09 Dec 2026 13:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851191; cv=none;
        d=google.com; s=arc-20260327;
        b=hREAPFD+lCFzR7MF0D9NRO76CiCutfQ1wGFU2yltu/pWVNhgl6NxVceUQqunNh1vpn
         dHIxjtJyRXCzI6jc1DcyD0Ppxjwo9XxELPxULVSFmD5rwYDdqEZN/gq6fkRycmQqZT6J
         FHqJpfKxL6Uio1frDeAQ1jTv+PGkWfTjWZ6bavHzWPOXGcIf/AncpBFK3D2MNtUnVzjY
         +J9LSwf4FzON90JUU/c6u1lOkxzHdlaeMf7Vsvy3F24af6QnMAkzOA8nv35WuLcZIFdE
         tR4qh54mYrTmHqvcLHMvaVzacSHYaIBXhmCRKxkx6L+Uyj8ZcHqEmeUM1yhuiF+rc53n
         3hMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=TTrsdJCnO6Fc2zC5tklucOJzMXUYjyYd2Mkx6c6wtTc=;
        fh=rmq/YLFzDAglBwji5AmBmtb7cJxq3EZCkg46fu2xnLc=;
        b=J2nd9v1UDBv7i4dVdm/m5v9X34kpvb5yxb69Ittbnf2fo7P9NkdlGht5Lnf6AwhVHK
         jncmsM7x74c+sl8pf1Vk2YoIVA2zEtnfuu0plQ2JSckzAxYXUcKJuqZ5yIRFYLYoi7jS
         scmiwaBScii4zHRfhts1OSMuSkQ2X06bRDuZMVQRefvBgFr9LDel9Qukv8GbO0gM+WiG
         g0YieeIFNU30ziY1o1z3vATktGCdMsywPMCTzkoXxFhw4NBD677mh7wCRNxZl0xsnGlW
         pnMFrij9/cUoVeSUNC472ooKkGFnJhrEHSYF5qrabjZoygUbZOESNWtbxCr1Wckpmbzl
         bANw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=profusion-mobi.20260707.gappssmtp.com; s=20260707; t=1796851191; x=1797455991; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TTrsdJCnO6Fc2zC5tklucOJzMXUYjyYd2Mkx6c6wtTc=;
        b=o86nWsh41ndGYWSwI8QOwTTOSryNDPaegdywertN3imnGKlmK0wr63LGpuQmsPgzCC
         70Hh18v71tXwxxygsqtJAYagO7h2ZjhtPhic4e1/XtOaf42JWIDe9KS/PlkgANQW2UDU
         gxbXP9CUxwlM9V8iMwzSX/WKTJECBag9DQF6g12OWx+qj00LQCUK5ITWchBq2e0YLQTY
         5cCXPnArM37KYV6jbun+wTHaU2TqsIjnDSsFrsWoEs4v/WvYsbBCoS9seu92GrjPsDLK
         R3NCBWnHxeIWazqjjxCFBdCXACmJwX5v+/ui0WreuP2ui97DfUpaBG/vUFAs9a8g9AxC
         VRzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851191; x=1797455991;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TTrsdJCnO6Fc2zC5tklucOJzMXUYjyYd2Mkx6c6wtTc=;
        b=eGgnEa1CfNHSeYzJrwF9tFUvQ1eqJKcD4iGG8JihUzRkjMpRT/RhLaJ1MlR2GfUlpq
         zVtjl6uqO93L67TViTzDFn3htpq5ddR/wuhlJ7IG0K46VziMD8aNdnPr5ieyEsUy/Llm
         sKEup2oWjOBwgc+7RndbC2DUNd9jItWcFnJz2ialSk1KRLlu/APg93feP1d9E2duHn2c
         37VsCWGNW0S9VjXBWhu61/qZh8kopiQ/Bo40jkCcmncL6uUaEepxMV3mphZCkud6Kz+9
         gDEzKaJjmkvr54YEtT+uM1JNhUPdt1tqTuLLh7aArdKs9b0urdESEnwUH4gxg0pyCi7p
         6++g==
X-Gm-Message-State: AB4q+uH2CujXVpuBKYZ2Mfp+aGNP+UkFCf+7EVXyT1iQGRqIRtebC/SD
	z4HWpQKdiIhawWVBcJm9t7GUCkDD+p/UvcTB9MfSDl5zJV0Sb0Oy0lxn02YIpBQeT/SNnB4hKaU
	A21H45j5LIyuAKvOcVbEwdzD0yrL+GmgwK8qdIfEvR10KC5KnBtWI
X-Gm-Gg: AZFdTZfUBrdLoPN4vLfgGcQuVlZ1A+2Djz7+b16ExFKpYC7oZC1y5BMCLluZV8cjFdP
	HWzd1AcgMwkfB7ELXAkAt40SQHWhJUcwSnvSNigfu2TUT6wpHjwSx4bP16uY10Be5am5k9KrlgP
	QL3BBWBaw7plfjJrtY0Vsh8xCwhVgwX5Gw5BycIpVMY0pNKot9EDqoJV1DHlHcA1TrbmPji/Ark
	o+BzujvH/gYdEMiprEi4hsYY/1L5dEIYMeCBwi0yD9vMEd6c9fEb4GAWiH3d/SozKD7BviZgQar
	ig3eX+PL5+FuPevPaqpApUGjMDBdwEb6p8SHo5sWToee2Z2dTsJvpGGWfD+m+tLES6xX4/7vvqp
	hWJoNdF4YO+47/xvpeej7mqZt3OS+bEbwD4zVu/94+nDPPQseqcJy4KuQ2/82zkKhbu58pBzieA
	hPYjTM5u67SC9Yuh8=
X-Received: by 2002:a17:906:c151:b0:c51:5f6:cf70 with SMTP id
 a640c23a62f3a-c5595992dddmr314218366b.1.1796851190798; Wed, 09 Dec 2026
 13:19:50 -0800 (PST)
X-Mailing-List: kernelci@lists.linux.dev
List-Id: <kernelci.lists.linux.dev>
List-Post: <mailto:kernelci@lists.linux.dev>
List-Help: <mailto:kernelci+help@lists.linux.dev>
List-Subscribe: <mailto:kernelci+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernelci+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernelci+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Felipe Bergamin <felipebergamin@profusion.mobi>
Date: Wed, 9 Dec 2026 18:19:38 -0300
X-Gm-Features: Aa3M54py99Auo33zLlePhoZJ1LYyvaFW8I4GWz_MFS-EJ1Jk9KNGH-5BTYjU26w
Message-ID: <CACcoU0Ga0xtKQZsFm_Wac42t6W=vo6XOfg5fuTX6Ja5dmzD1cA@mail.gmail.com>
Subject: KernelCI Dashboard release 20261209.0
To: kernelci@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

KernelCI Dashboard release `20261209.0` is available. Here=E2=80=99s what c=
hanged.

- Hardware Registry. The hardware list shows processor information and
lets you filter by registry attributes. Hardware and test detail pages
show board information when a matching registry entry exists.
- Labs preview. The Labs list includes labs across all origins and
combines counts when a lab reports through more than one origin.
Select a lab to see build, boot, and test results by kernel tree. You
can share a link that preserves the selected trees. The Lab Attention
section is disabled in this release.
- Navigation and touch. The hardware commit graph follows the commit
you select, including older commits. Commit tooltips show the date on
a separate line. On touchscreens, buttons beside supported table cells
reveal hidden values and links.

Thanks to everyone who contributed to this release.
