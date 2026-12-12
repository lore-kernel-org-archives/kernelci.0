Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033769;
	b=LptnBlJMbog84sE/X6GYBxyBVrNNVICrvAPTqydRv2pap2wIYz+RllqRb4cVybusvPrY
	 piYS/FzGNuoe6Uy3u6125qVmys8BA0SgN/90qmeZdTpIZ4HDu2I/VGBOE6FdqZ6FjtuWd
	 9vfog2Ee3hOWE8HZxx72upaDB18nQFVm4pUxiLglMSFUttr9W6rBe4AUC1/XKdhkLsj5F
	 otmDL12rkAToOF57etRbMbznFoem8Joo4svdgtY3DICbWEcDB6BdT6Xwj70305K6ecxVl
	 AwuLOWhGpoOSKgoQ8MEz/9E0bPJIIG1cgHbRyNwxJ4/RiREGNuqsEeDjtlwIy29F4lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Date:
	 Message-ID;
	bh=uf766vt7/GHW08gWMrjOFimNenPZ07vtDghkdbSaDjE=;
	b=jgP+2Sq4Tqh01APEIPHb6phuIAjxZ3L7evKNpqk3Rwx/A64MEUitBj4mYGWm97dmweuI
	 PsYLsiwTVLLqFkhboy8wwbPsAVogE3dYzVbEcW4tAF3IHOkd3qVeEkgWuG3az9rOGG48Y
	 cdG2aDtHDLQYi3KQf4cXb7NcQ7K45eqWdnbePyYqE6tjnsw3m52SdIpW53hxt11jw0jU5
	 70ULvkxCGn3GCDnEuhneck+7jSkfchP5ILy9KTijttlpl8TWo09mu2Ueud22Hwe+ZZg78
	 cPSdNA9BvdiVOE5rabvPf0w8u0bWUb9oxE2gJp6bJbrQ2aZHPeddUglqA8fZ+lFEa5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Oq0Wnm1A;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32313606A31A
	for <kernelci@lists.linux.dev>; Sat, 12 Dec 2026 00:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32313606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Oq0Wnm1A
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-389b2887035so1582915eec.1
        for <kernelci@lists.linux.dev>; Fri, 11 Dec 2026 16:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797033768; x=1797638568; darn=lists.linux.dev;
        h=message-id:date:cc:to:from:subject:content-transfer-encoding
         :mime-version:content-type:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uf766vt7/GHW08gWMrjOFimNenPZ07vtDghkdbSaDjE=;
        b=Oq0Wnm1A5K+7oRsF73n0bR1Tbn+pzNcIVFt7audWl3beaU0nzGovmdqS45miKS2kCX
         ytiDRx6bVucM7mg9lyY99yI1hyj63n32BOO4AKmJKq23MeIg22ddI6/lpfNRwRe0JvQC
         bWeFzn1ULKdxIgL5W5snX6SeSxugT99Yjj8Hevk/bynPfWTubWvURwdhRLjXfTWnNw9m
         +IvqJN8a3PSXMcBr6NJUo9ZCKftFNJ8shWgX8lX1cY+q9Rz62E2SIZpdAXrRtYnF847A
         AlCDKUKJH0gRP/wZC7bSgQ/JBi+NxNrCK+ols0SNUajJC6Nzg9ziUgpWNSxu1wm1QErX
         uBoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033768; x=1797638568;
        h=message-id:date:cc:to:from:subject:content-transfer-encoding
         :mime-version:content-type:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uf766vt7/GHW08gWMrjOFimNenPZ07vtDghkdbSaDjE=;
        b=gm4lzDh97oNd6s801KZIDtfie/jv5OgQ1oxaHQl7yFiaLlWz3i9yIf9yvO7TUe4LM5
         CK/JWZaDtZ6r2++ZcygO77kx0TGBlSPzFLs9S8qGQGIVYJM3YibKTOBsmka7CuggsgGS
         8vGIndluL1kh968mybKurxbzs/+XeQCD1BvYLhmN9DyXgHE/4KdFFBqC5lO0fEhlTAg8
         8oOocmfSSp6oYBFHSOAT6KrgRqLv6yigwAPc+P8IlhxOgJ6Xj3P7EiN82Scd13IRwaaV
         GMm/ta2QViULje20qWE1g4+WlcSVBi7b9mUwvwMhMu1CmHRaWvCv+gazobFztdZcp/NB
         UuUw==
X-Gm-Message-State: AB4q+uHg46B05mq/jpvhNZnK4lzJ1LEd8UqfB+sWz/iJcEx8F7T/gKvt
	nAaQ07psl6O+14PQCmBg63J2GS6JF/nt8TjYZ4dNjbMm3oZIQquIt90Pnj4lNBTmpAwJbjdZnuv
	tYJxh
X-Gm-Gg: AZFdTZdUnyD2ZVUq0nGm7FjbwUkGilJ3nD4c5AfEbxMxAkSKwoui8V7auK3qH8Uybrr
	prBqLKVepCOoAyXJV9GqH+uEeDtKbfCbPs5FPtQCsPp3l1TsmozS46lbTmRERjNYp1ncIoVFAWz
	gMNpmkslei/OaoXBFvi4pxOhkX7PeCqmOQ/Up2sWOHggynpid3AHbypDqkvv2ppgBofZrHurrsh
	QQEX5CgFe7jxJiGt3XhrlvXfrDEFHydu+Ww6X9yVyPhU8zTZ92VO3QGDYxXp9For7Z1VVu3YbQG
	RB0CMn9RU5DfppjvMBfhmHDTDLgRpoAQ/xzdy6gD2LRdUAeMXoRycu6xehKhdKkPAgAqxZEqYBk
	4xBcGT0pxoFTFM2JoqCXo2ejjZUKIpqk+MCyaiMBvSmAmfBR0+GHfmKSn5uudl/uj7bfJ2QFTEn
	oNitrjLa4mibA2JQDzC2R1mykq45zTTb+aBM7lVRCAHVpylVmyRbJ1jctlXdr3WD9r/j6aaLSn+
	WhqBSFddRYvA3mMYgMfP2TXlJ66TQdyoC10w9QKSbeLQ+vj535huoOT3PlCTVuejCvthUmFvp8D
	ny47fW/8UH+pHATKe2bewg==
X-Received: by 2002:a05:7300:7496:b0:36e:b05e:9a74 with SMTP id 5a478bee46e88-389e36638d0mr3740910eec.30.1797033767949;
        Fri, 11 Dec 2026 16:02:47 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm502324eec.28.2026.12.11.16.02.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:02:47 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: kernelci@lists.linux.dev
List-Id: <kernelci.lists.linux.dev>
List-Post: <mailto:kernelci@lists.linux.dev>
List-Help: <mailto:kernelci+help@lists.linux.dev>
List-Subscribe: <mailto:kernelci+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernelci+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernelci+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: KernelCI Metrics Report - 2026-12-12 00:00 UTC
From: KernelCI bot <bot@kernelci.org>
To: kernelci@lists.linux.dev
Cc: kernelci-results@groups.io
Date: Sat, 12 Dec 2026 00:02:46 -0000
Message-ID: <179703376658.62463.14548322274542089524@9d4d863af3b0>

KernelCI Metrics Summary
========================
Period: 2026-12-05 00:00 UTC to 2026-12-11 23:59 UTC

  Trees monitored, Checkouts, Builds, and Tests are project-wide.

  COVERAGE
  --------
                   This week  Last week           Change
                   ─────────  ─────────  ───────────────
  Trees monitored         34         35               -1
  Checkouts            5,184      7,537    -2,353 (-31%)
  Builds              17,703     17,936       -233 (-1%)
  Tests            4,553,883  4,114,734  +439,149 (+11%)


  BUILD REGRESSIONS
  -----------------
  A "regression" is defined as a reported problem affecting 0 or multiple builds.

  Origin           Regressions        Affected  Affected builds by top issues
                 (known + new)  Builds (total)         #1        #2        #3
  ───────────────────────────────────────────────────────────────────────────
  maestro     27 +  15 =    42             720         99        74        60
  microsoft    0 +   1 =     1               2          2
  ───────────────────────────────────────────────────────────────────────────
  Total       27 +  16 =    43             722


  TOP REGRESSIONS PER ORIGIN
  --------------------------
  maestro:
    #1 (99 occurrences) - shift count is negative [-Werror,-Wshift-count-negative] in drivers...
      Dashboard: https://d.kernelci.org/issue/maestro:387e4029f9bd25161adf07834959ca20e200368d?iv=1
    #2 (74 occurrences) - in expansion of macro ‘GENMASK’ in drivers/irqchip/irq-gic-v3-its.o...
      Dashboard: https://d.kernelci.org/issue/maestro:58544cbfea1990a1c721b80698132b14fe1b74df?iv=1
    #3 (60 occurrences) - Lexical error: Unexpected 'R9A06G032_RST_MIIC' in arch/arm/boot/dts...
      Dashboard: https://d.kernelci.org/issue/maestro:642fc1580494a67b44f119f0d3792e740a1cccd8?iv=1
  
  microsoft:
    #1 (2 occurrences) -  implicit declaration of function ‘ucsi_sync_control_common’ [-Werr...
      Dashboard: https://d.kernelci.org/issue/microsoft:85a431bbe0ea988804162578e6ffb3f99f00614f?iv=1
  

  TEST LABS ACTIVITY
  ------------------
  20 labs reported results this week (1 more than last week).

  Labs marked with an asterisk (*) are new.

  Lab                    Covered builds   Boots       Tests    Change (tests)
  ───────────────────────────────────────────────────────────────────────────
  aspeed                             44      44           0                 0
  broonie                         1,458       0       6,509     +1,235 (+23%)
  lava-baylibre *                    30     128           0                 0
  lava-broonie                      638   1,242     234,514    +74,308 (+46%)
  lava-cip                          752   2,354           0      -276 (-100%)
  lava-clabbe                        27     140           0                 0
  lava-collabora                  1,189   5,266     405,849    +75,380 (+23%)
  lava-foundriesio                  214     214           0                 0
  lava-kci-qualcomm                 184     852     694,331   +170,768 (+33%)
  lava-kontron                      172     172           0                 0
  lava-nxp                          191     191           0                 0
  lava-pengutronix                  459   1,203           0                 0
  lava-renesas                      118   1,931           0                 0
  linaro_pull_labs                    0       0           0                 0
  maestro                         7,356       0   3,105,350    +256,761 (+9%)
  microsoft                          91     503      23,044     +7,215 (+46%)
  opentest-ti                       119   3,071       1,217       +354 (+41%)
  pull-labs-aws-ec2                 101     101         101        +30 (+42%)
  pull-labs-demo                  1,438   2,509      62,968   -150,051 (-70%)
  syzbot                             54       0          79         +8 (+11%)
  ───────────────────────────────────────────────────────────────────────────
  Total                          14,635  19,921   4,533,962   +435,732 (+11%)

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
