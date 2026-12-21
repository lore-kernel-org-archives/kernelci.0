Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797881614;
	b=LXknfY9JZSW3rl//9dgC1FKqtZvlgIUv7uwckmp0nGXE1azb57jp4gAdrniAvtl4rVrI
	 gqxfEhdCqzmxOU1WHu3WrsF4HIPjy/L51OhVoI36g9fxatbxIyPWxPUMUcUQRjRjWqNrF
	 dlneaOupRgOgZzlJ16YgjAmwBZ9GqeUI6amFW6Y+3VubCWnKgSlrJiGoQKDUtEeP0Y+km
	 Ju8aesvgDjl8Y/xXMbBM+lagjfQDSPs/Y7f+vA7Ac9uK3as09+ANjShuPm5BsdXTzjOk1
	 flef5jQueDOaW3YMGinQLOUuv2A7fC/eLQmY6HcV5KDDM0yJY52ijq/vtPmjEV7xTVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=Soww1VVxyPG+QB6/R14g45ixpujyi8cRWUKpanDz8to=;
	b=P3+tML6DAMSVk1JBQbl/Z/YKMCkpyYKDraozmmw+Ryok7Il2W5ex3bNWekj2n4pWs0x6
	 W+PwXJZ9vG/7PUqU43pk5bNPOhWnfJw0ls8hwhG1mTNoVnXdt9AM1Ir+OVnLF5GqFNkNO
	 HPRaNe3bd9ldY4Y6D9nA0D3JOQMTnkcq5JMS4AaJfafxips6smotGWYxDI2PurSR/YMmH
	 cMqEJVFk0FS3sQ2gJCVW7KnlY5kY5KBwZDuJXGgneGQnE1Gv17YfuCiYQj+Qz/RDkHt+/
	 YRvYs6cKa1ZoM1OOQygkKJk0ei2JqipjMaEqM38oVp0o/HvdS5CBAvILr6Zenz/RzlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=profusion.mobi;
	spf=pass smtp.mailfrom=profusion.mobi;
	dkim=pass header.d=profusion-mobi.20260707.gappssmtp.com header.i=@profusion-mobi.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="BRd/7NYH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F968606A31A
	for <kernelci@lists.linux.dev>; Mon, 21 Dec 2026 19:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F968606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=profusion.mobi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=profusion.mobi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=profusion-mobi.20260707.gappssmtp.com header.i=@profusion-mobi.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BRd/7NYH
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c521de65d01so15572566b.1
        for <kernelci@lists.linux.dev>; Mon, 21 Dec 2026 11:33:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797881612; cv=none;
        d=google.com; s=arc-20260327;
        b=psBzULRP4kEzQtAd80qCtIap/qsdP+qtjw6UPwgt85Pl5mg5TEBMwWx9NMtLgLkBRV
         BRhjxC2nxxkzl0X3yhPHDfg6ThIoqRG5UHKgYo5/YYWW1PIbR/sQureFpG8sVspMyPv+
         HPEaeFQxcAIXjzAkTv5G0plnyVeW37nykCcROq5JjDcMU4BSk5/UaTqY21wd7hucFwSD
         PFBGV6RCqKyDG50LHDqAvqQV/G4Uzew6r1D091rUPmDY6uI440MjKpGBlopRwW6xo1OO
         GZCGRVSXFwO+YKPtLLr2qd/mFvmU1LqzwzINZIo74DIF7WBUmGgrj4l3w/LlArzQmI0w
         tutQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Soww1VVxyPG+QB6/R14g45ixpujyi8cRWUKpanDz8to=;
        fh=rmq/YLFzDAglBwji5AmBmtb7cJxq3EZCkg46fu2xnLc=;
        b=QNEuE7xc/MvDUZkH9i/gGqB+OfxFzUN+ZR4rUI5DApv68AL7YQi5+9VIt+mr/6RBs0
         ZeiqU/tVn8Cjx9taRASW/bc6nyn8/hKpkLyEEq8BKr+WES1Nq/6C/IPba9zIJuWWnwOY
         DW+4pHpyCJAjvg79S1fhniDL/YHpGHcnG/yO84Ti7/6dyRoCATjSjaHdEiyzYlx2I8+o
         fc/n+JSloJOfBSmqVAGry5B5Fj2NWnJ/6YY3GhGMky5xqGTaRQfsvI++pCmy0yEuUrx4
         0Iu3aTsdbirXxXsdQLJVwV3ubfYNYCsL78VXDgfeEDCbPSAGyzza9HQE+fY8Ar1qiibS
         9FUA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=profusion-mobi.20260707.gappssmtp.com; s=20260707; t=1797881612; x=1798486412; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Soww1VVxyPG+QB6/R14g45ixpujyi8cRWUKpanDz8to=;
        b=BRd/7NYHep40NxeuBwsMEVkFPfKgLjM/pSX7ANEyv7dkXiJtjQnZGzu0+wf3mRFHqg
         oBkDEBbdn6+qJ/AaKfTztphBnoAvTZacW/Ijp0stIqDT9B9D4h8c1uwquumAC6YlIERs
         YDpOy86E3bJX3Ib5aTbryRnFwQEUlt0HBRVGJe0yDmMT78h8G8YQ1vQWMek734IUj4CG
         V/71qdGtNwW0MLYX3+HJmVXr3JrA51wFM+oIFSvW4TIqTfMoI0Hw/TLS9SRtRQ/2tmMr
         xHkw0+Liy2IXD7QLonj3CGDbOaSfS1mddpFg52w/N7X000Q3iBiUvrtR+lXHFD2VIf3/
         T9xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881612; x=1798486412;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Soww1VVxyPG+QB6/R14g45ixpujyi8cRWUKpanDz8to=;
        b=fu8G0Skdl4sl31baY/FefVyor2xzRYHRpfFRg0V7B7xDeMZwd5pj9BAmyDCtQ8AATU
         8jHRno5U6/nbTR24nljwwL50HNuLvC9VpDwidHGO49PBbEdUZ0BWmkN7LFEWoHi4p5Ql
         3xLI5LaZq9KnrOqEaKa8Y1pGcv2tJGvzAkowl3IQvMGTW/txwWUWxNOUFoGc8y9/SxmF
         9tPLYochitUGkpydjfxhzIJAe7W1lciayIAEiVg8QsmwawRrO97sTbFbpoL147zakcao
         BEkQD4ikpVfoWLWB/SH55h8byp+I5ki+93zy+d6Vi8FLl7zicQCgYgA5GiXWmHHMsqZC
         XbcQ==
X-Gm-Message-State: AB4q+uFW/a2LcZ1Mw1F8Dnw90zHlvsd/nRDy3W1Mt3QVJj/CCHX/tWAi
	cPjZeRN9RzWOoAk5xgNICv4LxHHxigQZzzbA1f59dovWxo6yokwMT8csU8L40QHOvuXa7V0Xlg/
	SkbIYR0LktG57KR6q37x096hvYsHqRxlVKF+gx75UwE4Idh4mxgIrNk4=
X-Gm-Gg: AZFdTZf2F5DdEforQ19Q07cR1/+N0oX8mv1M/I+Evr4fzkH5nL8s+35OuJMNEza2ooZ
	9Dtr5up8axsEcqebDoQaXH4JztQwEjPrmbo2h2C/3d3NsKz8dt26xNd3L2pGw8qUBx0ErkF5knV
	k7hF4Dmec9Y7DqT1kl0HuvH1J38w+o68lviTg96JBeG835oEDjTOET/k5LZLQtKzcRxmPINBY0Y
	dEm/FgRL5ExXVo72IZfIvcfzW8QQqex4sw+YpBfOXlLIt5IZwr7SIfnkaC3amuW9noC3QhYzVEY
	/IyUzFSabyFbWlFOMZdDwJat/Z8tzcUQuNyKzS3APZGVjLGs29cibhi9oryCh8hr3mOa1OF0MO8
	T72u1M5xRAMKADZl2KtZceGV0ysQ9LQxTU39I6Vfohp0yjCwKT5WsSWCJBfG/c1T5Rrk1n+jDba
	r8N+i5cl9esg5dQsY=
X-Received: by 2002:a17:906:d54f:b0:c55:731f:c5ff with SMTP id
 a640c23a62f3a-c599c1fe3eamr507171666b.1.1797881611925; Mon, 21 Dec 2026
 11:33:31 -0800 (PST)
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
Date: Mon, 21 Dec 2026 16:33:20 -0300
X-Gm-Features: Aa3M54qqtBCF1Pnpls7FbLBRyCKYnAgdbLtamsIw9dS0COz92Lt4rCXe5I1Cdvk
Message-ID: <CACcoU0GPu5ziRPEcZX3Xyn=0fCO=J+wZ_VMkihN_Bjg0hvoDhw@mail.gmail.com>
Subject: KernelCI Dashboard release 20261221.0
To: kernelci@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello!

KernelCI Dashboard release 20261221.0 is available.

- Listing pages. The tree, hardware, labs, and issues lists store the
current page in the URL. Reload, the Back button, and a shared link
restore that page. Changing search, filters, sort, origin, date range,
or page size returns the list to the first page.

- Issue details. After KernelCI sends a regression report that regzbot
tracks, the dashboard waits until regzbot publishes the tracking page.
The issue page then shows the Regzbot URL. Until that page exists, the
issue page omits the link.

- Dependencies and cleanup. A few navigation links now pass
the listing defaults. Unused frontend files, backend helpers, message keys,
and packages are removed.

- Internal improvements for cronjobs schedules, packages and security.

Thanks to everyone who contributed to this release.
