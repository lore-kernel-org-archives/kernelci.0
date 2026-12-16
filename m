Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797464105;
	b=4Rnlls/ladO/FJHqVaXuB3Y+pidmWHObGVEReUuoVpGye1suP2Yj8exCeGKJqeUL6Nkt
	 OlIRq3mNo5GLxEhDckJ32vGOYwXPQmVduTSF5lfcx2buE3Q777Gsqcqic/i2NWZTYrM5z
	 oLSirfT2875Fx7+GLhGMD9/k9rGCVeyBEMYNSH2lAC2ID38DsVh25Z45IEtkosRr/iVXT
	 XWV0XL6Vtz/fK6AuzEjBo5w7IEV2ByN9nhVjIMXb2vfAeIgCsd4xqmbATLES86FvBVNzI
	 Icem4n0lT7ZXJdssHC3j5D4/nXmH3GWBU5HUMelewbxyAPrXZtnNhvuot3CWkpK+oEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5zLIgmdDDHGxUhY2VDAICRZ8Ip9TufR2Y5QW4qdCutU=;
	b=hZsxHw7t668jTTcZII8WM00+NCJ9VjhovSDKLO80TYnEYESwIZ0/4TF1aE55FDB1vW+U
	 o7sjO3jsaXSSQLROhf90UcJ7hBCnTXPH4M8+lU9vScuVZNey/147L0qoFtPf2ezE/u6tT
	 ljgeKEwuXDOXa5tpEMLRLAvvzqw/rBtDtc91sZXRniXSWYrHcZf9rRyja2OdT0XNpntMi
	 Fs5pm+Vo/QXKQ9RYdtyVaTfcP/BDmHDJ/vW4OGaL1VpBMth3mJ2u3gsYWhoPC7DiNK47k
	 JolSWpNIY6VVRgkYOfp60kLf/zBE+WzyafFbjBazIE+PDd2jMc++O3N4ZmRl+k8VqVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QG0qAsTU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC73606A31D
	for <kernelci@lists.linux.dev>; Wed, 16 Dec 2026 23:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QG0qAsTU
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f04b691931so34270e0c.1
        for <kernelci@lists.linux.dev>; Wed, 16 Dec 2026 15:35:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797464104; cv=none;
        d=google.com; s=arc-20260327;
        b=GaW2JJG8TPouiRtOMM3F48lKTDrlt8yTidc1FkNdZb/rVNLop7TpVUfFd7yAdgHru5
         dVxRtOrPMoAX3RUvGudOSnR/yQvys80NdnPkJzt1rromEXA0KZYXB7llNMBRIkWi2Oo0
         8WqLklrrbTZ/Hrgja/u2eg/OLFFexn75hawzMfZBRu3OP3k4v2tmKfcXU5O6FMIfHUBJ
         SVJ9Kg+0lUao20XOxWwccDGHeuPdormKm2TKAAJu1AzqJULJQ1NN1MUbvwEg8Ae6LfTJ
         BesLNIv7SezjzADGilAjtj2krWqO0qZlKsh9oSzngWXC5zJ0+Di5keSt2ycAQwmz4RCl
         6HZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5zLIgmdDDHGxUhY2VDAICRZ8Ip9TufR2Y5QW4qdCutU=;
        fh=XSipCDQ7Wsf/x3BktyS/bjr13cxqv+ZCBThx7eBdlpE=;
        b=VcD13dgxy6lwvOwyvKRgF1BX3GrcEwMwKvrmIxBEiNcHEEADOTr8MRy6J/9765uF6x
         hAr+5USRpkLQY7pAdb0PThyKVsZRvRRK7wLwhSclvV1hOJRNk2aYmaKwjbOE9FP48UkR
         sfZGQWC931AuzpKV+MeAP6ikGQwkndVh89gYcfogjkvQlEHNoVGIMEuEMDfDfuma/cob
         UsnugPuFMYbWDxwaxRKf4fpzwDrvAA4x61+/7z6vG+zgjO72VXGl7S2fFYNMwDipKrzb
         9TirhB6dIaOEqDFclqs6+ko6rqgUBtAajaieKl8WEmY2g6wm8XOQol2qAt3rR2xtzlN0
         jJGw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797464104; x=1798068904; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5zLIgmdDDHGxUhY2VDAICRZ8Ip9TufR2Y5QW4qdCutU=;
        b=QG0qAsTU0SSqeFLtJcNitOpjpfz35avmavM1IdrDNhRjPAWZei3exvNJfZFNWK05L2
         yNP+LRQ9+9ChWzoPEVfB+yQfFq5m+3N/OU0he2hZPiZ6YsIsDw/rlfqZqPp4xYWDjV6L
         tzy2hJEMttY8zGYAaQHUsQJRoY77c7qcC+fUoC77QlbRJ7kIShoS5AN3ri6gfxPmQJDL
         GBZbhZdeiD8kRr4KB7EMxAjsMs9cGL38RFU8vNvWujP+X18nJysC0BsGGJ7QBXzRrWGl
         qq/xYdBYE7bZfrHYUePTbJMRqGjqAJb4EntD77/ewBIU5iPNbAIPkQVpPh6EfeKNH3co
         lcZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464104; x=1798068904;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5zLIgmdDDHGxUhY2VDAICRZ8Ip9TufR2Y5QW4qdCutU=;
        b=u8cny/WrXNjInrO4wmTlTLhBb69gMSMDwJFCj9kWshel/IhcAiU2bi89c/HfiluoLC
         7DQSzbF9aYQAxgFyhl3DvsZ1yMPBQwrvu2XXubSSGJo1/zBSRRdHa0dep9ywKVoU+bGe
         JqyqbjnjxzFJZ3Wwu8EfbN2gaGAbiNGC7L9p8evwyOxnreb4cbyogBThxvazJwSZU+hv
         3i7E9FuxIEJz1iOX5TB1ZAc6mt7xr6YSSzXV5cjtOB3xB00MsVcRn6KSaCJKGq0ij3rC
         FbQC75oJ5AMl+4INw7nT9wBqN6Tlg3PIHwQ6gRM468E0eT2ZtFafUGR6+a+37MSJ7gfJ
         FRiw==
X-Forwarded-Encrypted: i=1; AL+hErGzCvYy3rhoVv7w047QQ5ApKAW4lpX9b22KpPNjwtgWKI+cBL5Z3pU3ESutar2lKIT7j9IhqvCMZw==@lists.linux.dev
X-Gm-Message-State: AB4q+uElkIZl4nB1ieBk6ulr/iWAL02odevKAjas712FmEv0RQShXF/e
	Fheq7h0TIubZRWPf5TkUD8AYig70W5wq83mxgoKy07xohWhGhR53slg2X5t8SoXNxl8mBcE37eh
	B8wUxZAwzgpc5M1/N8jWyxr7SxvJcSOhihnflYNjf
X-Gm-Gg: AZFdTZe7azSdbCOLH0nW+Dv1Dl0z3mjOysnlLjhnHyxmqAI8aS+Ppo4uo6WPN276b7q
	IGOJd6Bmeq3gALXJ10yzFsv36tkqLUEgX/8EEZXYHOD+DWD3pyT0PYbbmFnL+knGP4Qkw6secZo
	JLX35i3kAf8OMzwreE8dqvI2+XwtzO8b2r8I0DUXrcbZE7uUijyCW5kmgF0UvG0NAjUAr8hvR0F
	OZ1q/14TqhPf1C7fejXfwVmqC9JojB2H/MQ47ZjXFeIygs4oxfx4H/rXHr/WNQUrj9r6ZK0rIcI
	JF23QI+sS5tFM5aZSWk4BdifEGL3oRh/xlWt4TgSTeoUZGGE394R0gBY5wOylfYWZ6ByMveIKLE
	wTeREGWwZXZqqOKRzc2W+kP9VlHu0hZwO/nppRbLK6e4Q5QFGslKM+3lOMqTXUz3W3IzJps250M
	fB6t/i6Zf3HljjKulFIhxRP9u5NxBLQf986Wd7MOW/MwEvmlhrs0I/+MNgu+qdunbDyDdkrgALf
	VV3LsBfxB7hyKFgcGlAeNWsohEZNO77dHyTkn1MRCybHRrlzCjAxWP3lS5qJosKFPzqIg==
X-Received: by 2002:a05:6122:20a9:b0:5ec:c3ed:7d99 with SMTP id
 71dfb90a1353d-5f1bdafebcemr310201e0c.6.1797464103593; Wed, 16 Dec 2026
 15:35:03 -0800 (PST)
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
 <CAL0q8a5b9Ga83b-i7=Ojt8+ZsbT6EWozymC3ZO1TjLxDVKDOcQ@mail.gmail.com> <CAHRSSEzo--u6HennPa-woTWFYBuBSd0bVrDmakj98xn9kQE-NA@mail.gmail.com>
In-Reply-To: <CAHRSSEzo--u6HennPa-woTWFYBuBSd0bVrDmakj98xn9kQE-NA@mail.gmail.com>
From: Todd Kjos <tkjos@google.com>
Date: Wed, 16 Dec 2026 15:34:50 -0800
X-Gm-Features: Aa3M54rhogYwNGC6Ric_eRLthwtN76NetItEPSrUspGqE9Nf9PwMboEBQvw4k4o
Message-ID: <CAHRSSEwL=rna8=-b95+OZQPmpaxfyaSHPo+Vmd4SKPjOK8gdjg@mail.gmail.com>
Subject: Re: please add android18-7.3
To: Ben Copeland <ben.copeland@linaro.org>
Cc: Betty Zhou <bettyzhou@google.com>, kernelci@lists.linux.dev, 
	Tiffany Yang <ynaffit@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Todd Kjos <tkjos@google.com> wrote:
>
> Thanks Ben!
>
> On Fri, Dec 4, 2026 at 3:25=E2=80=AFPM Ben Copeland <ben.copeland@linaro.=
org> wrote:
> >
> > Hello Todd,
> >
> > Hope all is well :).
> >
> > No problem. I have put up a PR:
> > https://github.com/kernelci/kernelci-pipeline/pull/1713
> >
> > Will let it run in staging first; then Denys or I will push it through
> > to production.
> >
> > I also noticed we don't have android16-6.12-lts, android17-6.18-lts or
> > android11-5.4-lts, and we still build android11-5.4 and android12-5.4.
> > Do you want any of these added/cleaned up?

Yes, please add the -lts branches. You can stop building all 5.4 now.
In March, you can drop all 5.10 kernels.

> >
> > Regards
> >
> > Ben
> >
> > On Fri, 4 Dec 2026 at 23:04, Todd Kjos <tkjos@google.com> wrote:
> > >
> > > Betty, This is unrelated to our internal testing. It is the
> > > kernelci.org testing. See dashboard at
> > > https://dashboard.kernelci.org/tree?ls=3D20&ts=3Dandroid
> > >
> > > On Fri, Dec 4, 2026 at 2:50=E2=80=AFPM Betty Zhou <bettyzhou@google.c=
om> wrote:
> > > >
> > > > With kernel-pixel-android18-gs-pixel-7.3 on, we should be able to a=
dd tests now.
> > > >
> > > > On Fri, Dec 4, 2026 at 2:36=E2=80=AFPM Todd Kjos <tkjos@google.com>=
 wrote:
> > > >>
> > > >> [Trying again in plain text mode]
> > > >>
> > > >> Please add the new android18-7.3 branch to kernelci testing:
> > > >>
> > > >> repo: https://android.googlesource.com/kernel/common
> > > >> branch: android18-7.3
> > > >
> > > >
> > > >
> > > > --
> > > > Betty
> > >
