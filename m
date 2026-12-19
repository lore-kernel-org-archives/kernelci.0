Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638582;
	b=TgcjJ8WnmME2c5pwilhhQFprfUEDQDEJosep+b1p89H1OmM88gN3y6Ktym79y00ISVo4
	 iPcVI5yznLqkrDWjc+bqRuDDAiA2/SyPoECvM3AAl+BjxsN7R2hiGWqm3Bvfwprj+vDrH
	 5WQkByWVMy73wPi3fah+nCINkJIvpOxBW414AKh3zaPyGk+KYi0a8H799DjnEfTC2Ddc+
	 96OKzcCMZrlcgfYASkeT0UgHNkb16oYzu3iftRQycqv0nuKBWMHB1vWCEHLy4J211nLWw
	 khwxCBtK5md/csEua2hr4Qerl456qo5Kci4jojfHbEoudh6uGU/wUJe9NGypm/uweYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Date:
	 Message-ID;
	bh=aQMefV3EPs4JahDLggWiqHLqdf6Tqq26fJtgxTlFVjg=;
	b=PVXYu7En2m2CyuQu8rjZq4TP7EtS3b9Tc3SofOzHM6rSCK8dIZ+zilK7fFTTQJgFCrdu
	 j6TmcvVu91QikvM8ls+pjOqlbnL6UUb2ZNKwOtY+7p6qyhSGXxY8niefGY1vHMl2pR2Zo
	 u/qWPimwMA1DR9ocEL9Knbq6B+YBhlzR7f0e3Krvjyz9vp8Hg460gt7u7d2e0ddsf+5S3
	 KJ5zMrN9FJxcQcy2QUYH4fpbY6r8Qlbb1eF2efiZNC1YlHZ/hf4oDWBOCTWHs88mpG8aV
	 WkQfq4O27xrvm8Dwn2W7KDTc2xY18wKjuFS5xBR8u3EehaPPDpMsr8Fmwysj0BAoWRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=QGPgFrLx;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C565F606A32D
	for <kernelci@lists.linux.dev>; Sat, 19 Dec 2026 00:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C565F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=QGPgFrLx
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a2dca7d39so4124982eec.0
        for <kernelci@lists.linux.dev>; Fri, 18 Dec 2026 16:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797638581; x=1798243381; darn=lists.linux.dev;
        h=message-id:date:cc:to:from:subject:content-transfer-encoding
         :mime-version:content-type:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aQMefV3EPs4JahDLggWiqHLqdf6Tqq26fJtgxTlFVjg=;
        b=QGPgFrLxUlRmiRcTun5cM2atRCc37X2OrbfFfjPBlwUdeA9pOVVpcVHtNKzXkeArj+
         KSlBxIBo2YJlSlCyOZLPFpjcX0Uo0uVySB5nhbbUZRgIeu55XzSWHbf/d0FQXub1Efju
         e3c3MwNNryGo79rD6iL3pmdpUjLC1KO5yZr+jT1/VNvr8u7V2yV502+bIQUuJrn67ZVV
         hiCkdmdDbMFUm3MCLnG+q0VMe2rLQLb2Ssqrn8XxVTVtwJMNhjIzTqRRLl2f3xfwJUpR
         5P3jkxadLDXVfhpA+5ejhKA+ppyBp5WDlU/FXMnYRxdjuUmybp5NYYcu8Vst5PyMdD1r
         9zkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638581; x=1798243381;
        h=message-id:date:cc:to:from:subject:content-transfer-encoding
         :mime-version:content-type:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aQMefV3EPs4JahDLggWiqHLqdf6Tqq26fJtgxTlFVjg=;
        b=LF7kMDGV9FCjTr5r5JSlNQh/STl3cXZzKK0Pp5EVrnag6n3ViLDbilA9PCaqjZKDEA
         mvhiKA6RvKLTstGm15D8Q5G7PufALCKv5AIR8xDP3uVbMifahUWOzx3QQf4urK0cTKSR
         beL2196D9LlO3nIQ/zDq2HQYJC6B2Hz2WnaBfFo5ECbSux8KUC2xyBT7dO8h/tI/q15I
         fdLY67tKQgN1bI2UgnX2cGmHlL7ecDeS0h+eAZd/LdzZl8Fsx0tiZZrhQUVO2Mta+hr9
         mqLM6rEA3xQRbFtLcm8Eop5iHwCRzi+3dHqHlw0NXBsNWaSKKG1Ulkeo0ySQ7tXtzwhl
         JnQA==
X-Gm-Message-State: AB4q+uFopjgJNPUO7zJ7puJLyfQQJ2EIkplQXVXWLR62KDV/bOjXEK3e
	PcxFD0sMIDVEtB7idKr52shxNpYR7Y7PKzLpX40uPzTYLUqnFDCGpo4mfLQQ3xDVPmyj0Sn3AA1
	r61Wm
X-Gm-Gg: AZFdTZf3/5OLQHY1mgpChT8UoAZ/ZF4yVL3urEUMeUkam8rHAHXDKSxoyyG/csRKG6p
	Iw0aImCsCw+4ejeBe+SfcGiq7ulY66Z49icc65AFYWDJQfD+KgTmxMM53gP+pNwtqn1rJowFxFf
	MYi+2AfI5kCXmUHUPpwImcY3zh3mMYgTXwy8iBQAF+Udps/emptHBY2753YfJ9awkDAGRDjgnBF
	D/NsQ5Ytuqp+Dt5PIsfji/yd72D2h1fAzJccrFmalqFPDMGJtGTaIhWw5FQu/hsIfnkT+x7uuhi
	0ZUR4jxob9cgi1RDcIDj5NUOO/DsKzfnDQmSIz9tD4s69c9wzl8DxNIDToNA7VqoAMOiQVEak5I
	2/tRFlTIyIVHFk8w/X52+3MrH66EHK3inOhB4BuFiRvHGbyo/WgJ0wFXCk+dKdgnZrItACa7ZPz
	lq1sio0FRHwNFpO/guvWCsS3R4LnF3I8uCXf/fber1risyTLWiMLir++WqboTLaXtWGRRQ0Z/Ux
	KKrhu6EseM6QbWmECznb1+Kn/lNRDwUe5vNmg61P/7sT8OvhjpuZcv10BfHC2CMM8DtY9UTX4xy
	JQshwtmdo1tKlnd9BODmSNs1e+x5VsuF9f9pLW+DpKk=
X-Received: by 2002:a05:7301:1f10:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38a99cf6c29mr255989eec.1.1797638580624;
        Fri, 18 Dec 2026 16:03:00 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm349242eec.18.2026.12.18.16.02.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:03:00 -0800 (PST)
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
Subject: KernelCI Metrics Report - 2026-12-19 00:00 UTC
From: KernelCI bot <bot@kernelci.org>
To: kernelci@lists.linux.dev
Cc: kernelci-results@groups.io
Date: Sat, 19 Dec 2026 00:02:59 -0000
Message-ID: <179763857948.440936.14549298295546561198@9d4d863af3b0>

KernelCI Metrics Summary
========================
Period: 2026-12-12 00:00 UTC to 2026-12-18 23:59 UTC

  Trees monitored, Checkouts, Builds, and Tests are project-wide.

  COVERAGE
  --------
                   This week  Last week          Change
                   ─────────  ─────────  ──────────────
  Trees monitored         30         33              -3
  Checkouts            5,405      5,168      +237 (+5%)
  Builds              16,281     17,676    -1,395 (-8%)
  Tests            4,411,074  4,553,447  -142,373 (-3%)


  BUILD REGRESSIONS
  -----------------
  A "regression" is defined as a reported problem affecting 0 or multiple builds.

  Origin           Regressions        Affected  Affected builds by top issues
                 (known + new)  Builds (total)         #1        #2        #3
  ───────────────────────────────────────────────────────────────────────────
  maestro     15 +  22 =    37             421         75        56        43
  microsoft    0 +   4 =     4               5          2         1         1
  ───────────────────────────────────────────────────────────────────────────
  Total       15 +  26 =    41             426


  TOP REGRESSIONS PER ORIGIN
  --------------------------
  maestro:
    #1 (75 occurrences) - shift count is negative [-Werror,-Wshift-count-negative] in drivers...
      Dashboard: https://d.kernelci.org/issue/maestro:387e4029f9bd25161adf07834959ca20e200368d?iv=1
    #2 (56 occurrences) - in expansion of macro ‘GENMASK’ in drivers/irqchip/irq-gic-v3-its.o...
      Dashboard: https://d.kernelci.org/issue/maestro:58544cbfea1990a1c721b80698132b14fe1b74df?iv=1
    #3 (43 occurrences) -  'HMAC_Update' is deprecated [-Wdeprecated-declarations] in crypto/...
      Dashboard: https://d.kernelci.org/issue/maestro:cfb7db7bad026f784ab5093df91515e27c634b34?iv=1
  
  microsoft:
    #1 (2 occurrences) -  implicit declaration of function ‘SERVER_IS_CHAN’; did you mean ‘C...
      Dashboard: https://d.kernelci.org/issue/microsoft:6a732e181da936409878b2ba285eab81c57c3490?iv=1
    #2 (1 occurrences) -  ‘SG_MITER_LOCAL’ undeclared (first use in this function); did you ...
      Dashboard: https://d.kernelci.org/issue/microsoft:b3de5f509dfeb937bbbaa7bf7fdec810a083f9d2?iv=1
    #3 (1 occurrences) -  implicit declaration of function ‘disable_work_sync’; did you mean...
      Dashboard: https://d.kernelci.org/issue/microsoft:ccd63acd3865fc5084e885b14cdbae51e7bbd3f7?iv=1
  

  TEST LABS ACTIVITY
  ------------------
  21 labs reported results this week (1 more than last week).

  Labs marked with an asterisk (*) are new.

  Lab                    Covered builds   Boots       Tests   Change (tests)
  ──────────────────────────────────────────────────────────────────────────
  aspeed                             42      42           0                0
  broonie                         1,402       0       6,038       -471 (-7%)
  lava-baylibre                      61     308           0                0
  lava-broonie                      597   1,224     291,916   +57,539 (+25%)
  lava-cip                          686   2,111           0                0
  lava-clabbe                        32     123           0                0
  lava-collabora                  1,090   5,048     379,998    -25,851 (-6%)
  lava-foundriesio                  193     193           0                0
  lava-kci-qualcomm                 165     758     633,524    -60,511 (-9%)
  lava-kontron                      101     101           0                0
  lava-nxp                          178     178           0                0
  lava-pengutronix                  420   1,090           0                0
  lava-renesas                      100   1,456           0                0
  linaro_pull_labs                    0       0           0                0
  maestro                         6,446       0   2,976,416   -128,934 (-4%)
  microsoft                          96     521      24,566     +1,522 (+7%)
  opentest-ti                       131   3,323       1,291        +74 (+6%)
  pull-labs-aws-ec2                  93      93          93         -8 (-8%)
  pull-labs-demo                  1,263   2,218      78,387   +15,421 (+24%)
  syzbot                             50       0          57       -22 (-28%)
  ti-lab *                            1       1           0                0
  ──────────────────────────────────────────────────────────────────────────
  Total                          13,147  18,788   4,392,286   -141,241 (-3%)

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
