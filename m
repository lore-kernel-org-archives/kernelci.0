Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423793;
	b=pKqmWXE9yk1pCI1LnVktbBxNzxo2fYkFn3QOf55EkBNx7YZahRrsQCqOtiSTRegaO90q
	 nIJ/6tt3TfqMdnXzSfC0zmGiW+7V9M8votCRpb04IfbFR3M7y+FnTVkasfOYF/8yIVGV+
	 9uMIWiu+p1XuoQZFtlGsBnxerqq2/fRcgJl1LyjihbxKRC0TplnqX+yEWoziD9Yj/SQSb
	 NQaa20a1LfB4aw07OrtCTdEO+UomFNNR5N9lF8BscjNFruVCUP0I3qb4h9ypfLLOAoPsF
	 nE9qnMJjjd3+b+TxF4t8utgCgV5jTPI+gNrda9VrZa0Xze4upPNpZkZdibyS/zOhXeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=TWdrC5+HEt2dtfIUgBwc+/pdkx+Q6nmFuHN7xdqKEvw=;
	b=MfuEfZQwE3bobth6m9rUWrO39bstQqTo8hxPXX4YPPUmqf8DcNifZuJEyCZTi6rrVlYy
	 Sx3NGofby3+uILzome9HWWVYbA3deroXVwsdwif5jo2ggiL9EB9YMoEB7y+lIOLUa9uuI
	 E04sMASkYnjkpmzMOWmtg4rbQonmR+66yT8W9luxXmpz9ouYDzqvo5fmHx4N8ji7L1DCx
	 j6/HI3qtLVzaCLHN98AEJlzGo9VuSUyPCNGuqbmJ7NPXR9SdZYihm84QdZe4QxFYTjNbr
	 vw/0CGYs/dUThDUklEb0i1uoQ4pq1SdH8cttBVOEfCb84IPranAmNwOGT5J1kYrFSlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NG19N+aM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77BC606A322
	for <kernelci@lists.linux.dev>; Fri,  4 Dec 2026 22:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E77BC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NG19N+aM
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7d65662077cso802193137.3
        for <kernelci@lists.linux.dev>; Fri, 04 Dec 2026 14:36:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423792; cv=none;
        d=google.com; s=arc-20260327;
        b=BOh6w3V/RbdY73VPah/wkMiR5EnZYBJx83ZXe6rLq/en1iRtWPlHd0lZHu3Oeru6Md
         D1dKClQM1L72CqO5xZA5wJxJGrDwh3xnkfEnduU/agSGXn7xr4WNG/q3hQJolWMjP+kQ
         3tesUm8laTiIaounJWmgKX80TcbO8OBrepbCTHGSSddnuBys5MzcmuvQPTJabKwmSlw4
         GU3TqICe9RCgVpeJauqJ0d2BchZ0ZoDGhLS6O3UCT0nkgifGAX/c0ssDGeM4EYBDHHda
         rGor342IU44fgMaMS8944da2gGsiZ6KXlH/Cs3GnH47uUsoqGk2x42Q6aWdzNsp5Pz2S
         2bng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=TWdrC5+HEt2dtfIUgBwc+/pdkx+Q6nmFuHN7xdqKEvw=;
        fh=5bB3K3fVNOP1x7GQM8eBYfkAfvmpbV+hwPEU38R+B6s=;
        b=QMSL+Bv1wPx+vv/DZXn0z4zzS1xTn6o72NA8IQKFCdV+fuLaONy5KQdYueiekxSQ1H
         oqQvCH+WEGMBn1e0P1VgvMXdT2y2IDP+tLTTAA/CAxHrN7f+v+VMglT1garA36SnSDYi
         wdUvEors5O9PI9hjmn4zearHYsxMt2gN8eil56YNzoYE5q8sAuMByaMVDsqoDwDD3YWM
         /BulBzXjQ6Cbz59Yxv1UE/Ba4BeW8NZZqpaDh2uxUfuRRiylY8FzMKw7wGJG/XecmirG
         lbev/Ugj/5XXHTTOy2BJv2vedRsO0CosZPQJH/sd13HHohVO567nE1dnweQEtjNvkFOe
         U/IQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796423792; x=1797028592; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWdrC5+HEt2dtfIUgBwc+/pdkx+Q6nmFuHN7xdqKEvw=;
        b=NG19N+aMjIdUz9it3NRneAzS8fbGug7XAr4RkMptYniPAXnmLRp4khkPz9BBohz5ED
         +3oflHXBrWZN2QSzApPLLIoxyBd1qpOZbxX6oF5bhw+HHZwihZ8FzyMsHEsbyRyDKDsC
         Y5FLtMHbDi3WjNbikcWCiEZWJOerD0KGeOZ1K4bjg9/kUoDJEDCtHYobV7HXvKojngoC
         5xt0LYJT8g7gR2ghSZugX/fiY45XhzQYAvO5RCBzos38u20nHBGVnzYCPAXkg+hnxbEA
         KiNRE1ULuOFEXBWW4h1CMDOQd+ssKhk+ujCoY5+HU3DETihkkvcHkgfAbES/qx/PGzA3
         IcEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423792; x=1797028592;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWdrC5+HEt2dtfIUgBwc+/pdkx+Q6nmFuHN7xdqKEvw=;
        b=jpCBGUNzrxCQ/n5TsojlY2thm7OaYVEKCGuthLqH47ZC7mcutrdsweL9TBAExnFnSt
         vs5ho/w8PjwsYmuU+RJey+kfEu8RBFPFyR+/uKkZ18/UFFNDSWM2AfvXjQKSzWvmUZez
         7OAJ1+zLMcCQ3tdMxNIhFwju2VNTJJQOm0pj04s9hy4evLntX6VYEh1N6lbFDBm/NY9d
         rNb5+v/HMFDsIFY9Rp1InQNuvsbDdvzDjbOX+AxquKIO/ruJCSDCDjmynMw0C7sS3L6z
         9/8MMwyMm5Jwf/Rtq+yTra0BKQNFrFg9AcQNRU4ja7TmxreTitvfP29JYVqvoKrgE/gd
         dbYA==
X-Gm-Message-State: APuU4Z9EapYDdm50Td0QUzgIz+Vy8U9hwTuSL8P3JjQdjaf7q5bnoJ3c
	S3x/a6iaFTC1r1fdqi79o0r08mFalR2/qbc9xy3zHD1Eg9OWzNaoxV3TWBJKY4rejG6jeNhHtsC
	4c7QO3viUa8qvz4xQlt9uub2qnO8ZAPpEBzdw6JevBnT6mt1gn7JrUba4
X-Gm-Gg: AZFdTZeo6EoQUOibtOHWLnKUDOVd4Bh/LZhxVccc8oUvLuiwbMJ53xOdc7WJUk77hOv
	dMmmQ3ACRI8EcNm8G+WIM362anZQ2o3ecabF5rr9UIldXEYvlRJGOyI8H1myETzPgtL3FYDdgKE
	22s9slH7sxloOeKMH2yUJTLqM+h+QD0ax6h0tyK6KTzpiGnfgU6cG6eQvwalcCOi8zrFyN1u2VX
	r8B18ZvOZAsECVxzCN5vI1/bkMze7E9Q/tNX4t2M+cU9iFwWA2dfswyJC/Zno+m2frp7j/hhrxe
	4lqLCS9AKu0Z6hERtCStOQb1hZiCjgmR7K1ygWGPa/miZtyXKAXtMQ04XnEN/T3rHsCu1uuR5jk
	wlbcvzY7NO8wGAx76vZiurlJFT0Gp58xkaX2VPZuAVoYsD+PsfxT82i157D7AIwWzMZFY+Wk/ZI
	i2MoOsoPcvHA014fmwsU2z+iKPbCLuWCuShjkERJRAExMfkran2/8OizB4xwP538ya1r5mIfKhz
	W+NEP9DCIStuqlbPg==
X-Received: by 2002:a05:6102:3f16:b0:7c1:62d2:e18a with SMTP id
 ada2fe7eead31-7daec7b4378mr3474047137.16.1796423791461; Fri, 04 Dec 2026
 14:36:31 -0800 (PST)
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
 <CAHRSSEzYxAYwX8N+eLWjtJRpSTKi+CoMYnEDR74V7_K9Dok2Yg@mail.gmail.com> <CAHRSSEyKxA_CqzjJJRz=0GCz+0XeFj55DgWjw9CacTqzze7wzw@mail.gmail.com>
In-Reply-To: <CAHRSSEyKxA_CqzjJJRz=0GCz+0XeFj55DgWjw9CacTqzze7wzw@mail.gmail.com>
From: Todd Kjos <tkjos@google.com>
Date: Fri, 4 Dec 2026 14:36:18 -0800
X-Gm-Features: Aa3M54q81P5IXUoYwGZ8A-fFKJjUyzzy8Jw9PuIixxm5i9H2IzFvmsr8KWrpvec
Message-ID: <CAHRSSEw1sM5M8KoXAhgcQX8DHk2=WpncVStY0VLMXKQdBf6N9A@mail.gmail.com>
Subject: please add android18-7.3
To: kernelci@lists.linux.dev, Betty Zhou <bettyzhou@google.com>, 
	Tiffany Yang <ynaffit@google.com>
Content-Type: text/plain; charset="UTF-8"

[Trying again in plain text mode]

Please add the new android18-7.3 branch to kernelci testing:

repo: https://android.googlesource.com/kernel/common
branch: android18-7.3
