Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796426897;
	b=2CJXqCxbnq/sd7OaFZ3wvCZU/uAQRwmcQmDr3F0kKrkbxuYVUyO4/vgJe9rk5EYBXxfC
	 JUBgr9rrEn6+wolFCyGEISQ503qpXNw9MMkCNi1xms/GbSMCAyWLU1rAEturH+H7AwF5j
	 eWQvwAi6/lONJ8c2Ub/EbDJZaQ0SMoOg/1gxxUXh0Z5kazx+lfrb0CFBZb/Ah1z+su6hK
	 ym2YJYf7hz7idP5Q1xcBLXV6YggNRHOu0p9dc0oi+vJN6+iPJQ+4Um+mwIu4jb/coi4Ca
	 z97RxYkLsd+c61S001y61+dClmy/UG1W8XeM7fT/Qgj1sBJy9R66HZHuE1wbZjOQG7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H2T1qhe9jWoojKBhQKmrgb0iQ3LAaLQf3IfMMt1XoBc=;
	b=wNpL3Blfw3ZV7V4s4+6hCSLbNLEHhlVzpzH0QE9bBpdHtpcAPK0S9NXD8/dgK9b6uSE9
	 SN98gpcivvX3fvc9zpq7E1Ad3NH0lkPrNfCp6kuuv4RqZgdyJ+Y6nkOUuDFhawchePF5G
	 mZDbUaAK7CyZzWQhQ4Qnb3gNrJtHMNlXTUZVVlSLbj5Mele4HUzyQlNCxZhTs4K3/WHWI
	 anQwkWt9/0kzHuQ7lq5qhYR3EmhYnkE5brtJ0OfX6OHlsqK3WP4qx7qh1cIiYiDxsXn/F
	 nz9dBKBRZUhJSZxauNT9HqSwYLPggGWfDMt0wK7wSsp9Z5T4Tbe1xtGycIhhqGHh9Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zggs5PQb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5110606A322
	for <kernelci@lists.linux.dev>; Fri,  4 Dec 2026 23:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5110606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zggs5PQb
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7d65662077cso820473137.3
        for <kernelci@lists.linux.dev>; Fri, 04 Dec 2026 15:28:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796426895; cv=none;
        d=google.com; s=arc-20260327;
        b=GLjMhFLLspREDjChuiwwktEyi1+wZNUDaK2za2vv3jJzIgKn81OVaAdKbQJok5xNcO
         OxzvRDxO9p6sTcnqAAYee0m+IYa6VOxCByB7XQWINDJ8G4cBOPH3OseGr60nEnHHhg4/
         VrkbUO7/fyni1jJ3wpqZ4+lY3mF0rgk0JO6cANGKxyO1F1/Z+MHQybEK+DojtxUuTprR
         BEbJ5F/1m/lv2tgNwmp4iVv7Zp2L4CSDUEe7GMdaUr38n0JN5kq0DprfJGssztaNtCxR
         JYcAmVi8tre3t5AAkxjR8rTp+mdhR9J6Jceq5er5qkOOdoB8TH7X0QCS8c1I7X+yKJRl
         aheA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H2T1qhe9jWoojKBhQKmrgb0iQ3LAaLQf3IfMMt1XoBc=;
        fh=HJqyluEoBEIlQkKrNIZJiVO8FwyiOV7/VLaI5NA9TF4=;
        b=e75wNWNwiJetbyFYGyjkqGvNh3AUAjg2CvA1GNq4PLneN91FxmeXsp55We8MdniR0A
         bHQdORgDZhH+cD3aMw5qqd0AsWP9WXdfc/UKfEg1ROMBezVZ4xzhJFd069DwIiEHQvzX
         XiNewKvMLQMKEs6FIVdTiio4EiV0mUpzffcvZOr8heFfQqUe4p62QT3/fFs0E+Z7c8I/
         H1kmoSQq4JZ0XP4UHcf7OyZTB/xHWaYs11VhuQ2MvwXHAIAUUC0S6kc4rQRKfJUNKqEQ
         Eq30gbvo6FBVEPehUO87zbwl0+jDCs7Js1o4GNPbVPRDquJ3LEVlUY6zUvtdAB4MXsl4
         bCSA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796426895; x=1797031695; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H2T1qhe9jWoojKBhQKmrgb0iQ3LAaLQf3IfMMt1XoBc=;
        b=Zggs5PQbNHCvMk0GkqvtH54QlQ9PZ3uR2f1gtYwTHo3Ips/FQW/G2FRid9ULQJ1KqJ
         45kOyy/fIpeZVsFhOhhgffkquW60tBlSbT8pb70PbK0YvRaJa/wd8uPqEhzyoPmCVYKi
         9itncnrX9KMWjnMRDpgrkn5vzWz1vqJwRhr1I3ic5wOZj3jjNKLYz224sKChWC/KbShG
         5AD2XRRSTmWJBmkQTkkj4uxsLIdUqu+lSrqJcwpGx2XkZ3c9mUj9ETEBp61uvMiflPex
         PtyMVkfQxWCrQZ9sHQhIyApySvNc2TlEdvtUtWJ6d/IMR+TUpXjc51B3yEEaSa3kBn4I
         eNLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426895; x=1797031695;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H2T1qhe9jWoojKBhQKmrgb0iQ3LAaLQf3IfMMt1XoBc=;
        b=pUQDS2WpAj7mx6YFRIdtQ/OSHDu1ke8SrHNke8ViMSKk5Mluf6FwobKgr3hsBG4Akb
         nydSGqmlA8iavlQnKElkN4igo2oeSgmNA45su9wbr7ZbAWUoCUq8mJ2QWBC9OLttyP0N
         j+0DmqEB6hq+C5TzwFAdvx0bIN06NzG5aHGInk87IcTjoe+qdZ1D1lGTgHeeUmm7L5+Z
         cZc6pe45HKBaC1Krl+RoJpkfsIrYdjYLrfhlsbG2TpTb+NfMt7dvGLkniM9citlgO3SM
         pl6Igk5YPlC4OXbL4BFQkUj4AvgCjqGN43x5sEAnRZAKZio3AOafjo8EgzBJ1vCbvxKO
         gSHg==
X-Forwarded-Encrypted: i=1; AL+hErEQIN1iJZ714Sb1zagaraZ2ZdSltoFzRTFHSPbQ5OXkeGE9KizHwxmmT+PP8wRjOAJOLhHIE6wxBA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8U6wSPXhN47JDHVxnKVgBTJbd8KYxGesSDqunyF4qldrSuBlFx
	7ToLyVKmHhagGjCdkzuB4AVrZ5M+wdCqJBztldGeEWGlkqe27kSz6ZAZgQJeZ4TpQ7W9uyXvXkg
	YdHxcs0shmXalx/KX0zQMiy843rxYsiZhv1u5BRiq
X-Gm-Gg: AZFdTZdTwsVW4cYHGCle/MGnd1lTMD8sxp/P8uAt1DdLi3jTwRB1/ndHF72u0f+Ao89
	2XycHRWZWhPH2Jyws4lcGXAZmW8pm7+JRCaml/Mg/zNd3iLHAn3l3tro2Rn/i7S33O4MsliRJ4o
	WaRyACsE4diVWvHq6gy6KgoVbkpzipNi/+cHnN+z5fO+oKiOLwl77HynMfDg8HiWilQbuaYS4Cd
	0cjXuy8ApNO7QnY3EqnctFxxqzgyIzG+q54lTkqj5TpEZTqEG+g4G/Be5RwlN1pIhB4VY7Sn2+c
	fdB81k2zDNMRWVECE8xcEWJN+sx1Lfqrn1wiEN+Vp9vQiiGIemVxojC58xusYhx99YLOyhuAaRF
	1dI1IXc7zOePoT0KKSCb5jGLQ3H7YcPk72yMnLkfq7ggjISvAZdUkFNfpFSdGbtHipg9IvI07IO
	82/8ooxmk4U6yMTtEfF1RElMjb6sdjdkjBe6tuu4Co+LmYcrAvkU2irVRhOX7NKTxJwIlNB62WT
	CUAUoZ/rrkFc8s9IA==
X-Received: by 2002:a05:6102:2912:b0:7a8:15b9:dd34 with SMTP id
 ada2fe7eead31-7daec545beamr3428826137.2.1796426895038; Fri, 04 Dec 2026
 15:28:15 -0800 (PST)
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
 <CAHRSSExZ1QqhQqc2V9-XeFguCvMV1U0=dTdU7jLGwvBE=xZcxQ@mail.gmail.com> <CAL0q8a5b9Ga83b-i7=Ojt8+ZsbT6EWozymC3ZO1TjLxDVKDOcQ@mail.gmail.com>
In-Reply-To: <CAL0q8a5b9Ga83b-i7=Ojt8+ZsbT6EWozymC3ZO1TjLxDVKDOcQ@mail.gmail.com>
From: Todd Kjos <tkjos@google.com>
Date: Fri, 4 Dec 2026 15:28:02 -0800
X-Gm-Features: Aa3M54p9o28EZW63t54VSt9AK6W2BNHs9sSWdROFnN2aChxnynnZHp5-t-Vfu-U
Message-ID: <CAHRSSEzo--u6HennPa-woTWFYBuBSd0bVrDmakj98xn9kQE-NA@mail.gmail.com>
Subject: Re: please add android18-7.3
To: Ben Copeland <ben.copeland@linaro.org>
Cc: Betty Zhou <bettyzhou@google.com>, kernelci@lists.linux.dev, 
	Tiffany Yang <ynaffit@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks Ben!

On Fri, Dec 4, 2026 at 3:25=E2=80=AFPM Ben Copeland <ben.copeland@linaro.or=
g> wrote:
>
> Hello Todd,
>
> Hope all is well :).
>
> No problem. I have put up a PR:
> https://github.com/kernelci/kernelci-pipeline/pull/1713
>
> Will let it run in staging first; then Denys or I will push it through
> to production.
>
> I also noticed we don't have android16-6.12-lts, android17-6.18-lts or
> android11-5.4-lts, and we still build android11-5.4 and android12-5.4.
> Do you want any of these added/cleaned up?
>
> Regards
>
> Ben
>
> On Fri, 4 Dec 2026 at 23:04, Todd Kjos <tkjos@google.com> wrote:
> >
> > Betty, This is unrelated to our internal testing. It is the
> > kernelci.org testing. See dashboard at
> > https://dashboard.kernelci.org/tree?ls=3D20&ts=3Dandroid
> >
> > On Fri, Dec 4, 2026 at 2:50=E2=80=AFPM Betty Zhou <bettyzhou@google.com=
> wrote:
> > >
> > > With kernel-pixel-android18-gs-pixel-7.3 on, we should be able to add=
 tests now.
> > >
> > > On Fri, Dec 4, 2026 at 2:36=E2=80=AFPM Todd Kjos <tkjos@google.com> w=
rote:
> > >>
> > >> [Trying again in plain text mode]
> > >>
> > >> Please add the new android18-7.3 branch to kernelci testing:
> > >>
> > >> repo: https://android.googlesource.com/kernel/common
> > >> branch: android18-7.3
> > >
> > >
> > >
> > > --
> > > Betty
> >
