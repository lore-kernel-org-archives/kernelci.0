Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798243254;
	b=aMz3fpuzIoO4Ba/CL4BaF/wfW3q4W92TU6vTgBJRhyGFi4conZnpSv1xSJoC4ediFCcR
	 AZ46U0CCO8v4axHI748iFogQp8RYoVybOOfuk08xkg1UoOurUZJjr96EeHXrAZxefROn5
	 dVgCl49zLxxM1qUUKY4pdSCh9o87ZVc4txTWB3pyZRg0Sy2AUH6U/4TUYijHHz0GuX2ZG
	 Pv0ONbgi45Ew3OR2ketXqx7xeDFiOejQqu3+/PKV+k+bOQaIFyDb2HR7tcUOc8jYgAxnR
	 uMsqSvhkJSMJoWZPVNrM4T7nhKGBa8HYtURkHJCfkdNyjzIR7teuzJvp6Srreinniqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Date:
	 Message-ID;
	bh=9sbfKtV00mn4YlX2YlZnz01zlrMrRO8CEg5Vb1cz4yY=;
	b=kXFwWkVnUjKgC64C6OzTQjH8mMCKwYdCpEj6cvInmbphVqJqh8mjQrl7rxJs8DXU0d9n
	 MPjg9ZGd55wVWhyFa52BDILFe9EteU/P3gcAUlkFVbktkuAHglmTlm8RDdUllkIKOdH9f
	 sdokfu8uFaSVpGpqiOkTBBtiljAphdJ0cQHEtl1FopR/7kiz//QdjCuQc4Gr0j+/0k1RG
	 3jYyR+V7BecNFxX+wtzmkSLrzhDFqyRDXdV3O+vxahoauu+qS+Pycqk+7WzVoCz7CajKS
	 oUUmkPsfC1P3pi+gTyS7xRYmzKhcQCd0SpsQcdQ/hRTdM/42YKTFMIk2XV0owQ7Yg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=B8gNPw7j;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4325F606A31A
	for <kernelci@lists.linux.dev>; Sat, 26 Dec 2026 00:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4325F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=B8gNPw7j
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d1f92f073so1197105eec.1
        for <kernelci@lists.linux.dev>; Fri, 25 Dec 2026 16:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1798243252; x=1798848052; darn=lists.linux.dev;
        h=message-id:date:cc:to:from:subject:content-transfer-encoding
         :mime-version:content-type:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9sbfKtV00mn4YlX2YlZnz01zlrMrRO8CEg5Vb1cz4yY=;
        b=B8gNPw7jWvlUeF3vUYFf1s3R4RYRtvj0znDunXfYfJHQDK0DkhyEytwP7nRQGqULi2
         9qksQKhvU4M+B15pKZXArw2EOE0f1li8/typv4g4Bh6LC4wReKxaq0m8HOFHbNruBBRF
         Aq9qFWmyXq/GgQPJr+hkYt9jV+ui+u665J7va6N+LXLnLNanWae4bETEIS1DGv0pB/fI
         9B+TUpL9iZeXMsxYy9QOQGCA9VQEh1j9mwrz4rsMcBz9ZiQEG0qpWoi+Ora+FVnn7iHG
         ZsQmdGPlpSlCIwx3U+CsiFvtrVBTk36aRpCp4PltW3n/fwL5XOYRx5SHkncmySOri1p7
         sHkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798243252; x=1798848052;
        h=message-id:date:cc:to:from:subject:content-transfer-encoding
         :mime-version:content-type:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9sbfKtV00mn4YlX2YlZnz01zlrMrRO8CEg5Vb1cz4yY=;
        b=Pc85gOuNNhC2uV299BXLoz1BSkDF7yhhMVPLnsHHgrWGuDesNFodFSHUbcKY7DksKS
         oON0kecFZqD0JxDa/RxXauFF8xyl0HW9uuI543nS7v6HVxFm1A5YGUa5KG2Nwj8NAW0S
         en7ow6p1XbK4HCBA0eFxZE+GFWu5RV8Nke5jTtd5ZFpA1EoEmeyIgwe95cPc+HZaGA3y
         Uf+pALweLNSCP0DJfoYKjwpKeuZf8520lKTXBozXZ0PlB1q6udwnk+QvCZ8f7rca8UGm
         8ioNqJnrc0IgFUYnDc2RSWyDkyf/5X9fn1T/NGjF7vVEsZF3Jvfnu8Ol3ic41sGh7pb+
         vtqA==
X-Gm-Message-State: AB4q+uH4A+cR04Cb0v/VzQjr5Da+16mzjQuvsJyr3hERXY5SKoUGiAHn
	0r7nkRUIsFwf4EnksIDtv/EJ+Sp7p33JDSYJmNJjL4jjQM8Z1I0CvLiGdoWx6GUZQPQd7ikX8wh
	brs5D
X-Gm-Gg: AZFdTZdV5EyIyZpUxASzQsi7lnOgzv+5HVHk/9CAI9AYQTWdq2ym6EHb3MB00GsuUnQ
	S6Irb94Sz8Gh399ll9z9fmvRQr5i45rnkLNF0wu/nIWUJihk4N/Lbhd42l7tzvTEXKB7KFo2V66
	Bsb4B+tMzvrJvrZZ4ljOhSX/KFNRZSJkqaXOVaF6Jr+VDa0Xji2G//M09EbTsMPqPO9EvaDNhht
	1/64RtZJfdeT9mEb2gNpaBDVd8YOvtNsXRfA/Dv8U9iSxU59gif4uVLJ7NE0/l48B+6fJpd1w4o
	7j8BHptyudXFhQy8KaSTWkcmcUFVaDFtHoJ4Dyy/TlhF4KtqG0mog9M7+fTRLIVUhh2YSAIA5Vo
	UruSo4BLNzm2+iH8n+YmTID7k8M/v5OkJ9MNJCZmFkcdMZWNY00dRmyHkI1sxvvwT0JzxaVpdRl
	Qa5BOk9xsPMQyuDS4iJ4pXf3yrS4lTPdBkPOoP1lLQJ7f4Chuz1+QtMko/4CuLScSUZLbzSIt1o
	8YG7zVBirZbfSCNyWEvn0WXaJtxxxdEHOozU1bi92jECoKyWP8kB0j+9yOHtzFIwMLfSyqCEKJ1
	plSduE9AG3mjaX25mftlhZvZNktDtQfEwQQ9Ss31RbY=
X-Received: by 2002:a05:693c:65d0:b0:38d:2174:1145 with SMTP id 5a478bee46e88-38d21741434mr6254853eec.13.1798243252121;
        Fri, 25 Dec 2026 16:00:52 -0800 (PST)
Received: from d6824bba8b18 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm28631932eec.23.2026.12.25.16.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:00:51 -0800 (PST)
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
Subject: KernelCI Metrics Report - 2026-12-26 00:00 UTC
From: KernelCI bot <bot@kernelci.org>
To: kernelci@lists.linux.dev
Cc: kernelci-results@groups.io
Date: Sat, 26 Dec 2026 00:00:51 -0000
Message-ID: <179824325084.228856.18310849383080049757@d6824bba8b18>

KernelCI Metrics Summary
========================
Period: 2026-12-19 00:00 UTC to 2026-12-25 23:59 UTC

  Trees monitored, Checkouts, Builds, and Tests are project-wide.

  COVERAGE
  --------
                   This week  Last week          Change
                   ─────────  ─────────  ──────────────
  Trees monitored         25         30              -5
  Checkouts            2,498      5,399   -2,901 (-54%)
  Builds              10,448     16,238   -5,790 (-36%)
  Tests            3,938,481  4,267,320  -328,839 (-8%)


  BUILD REGRESSIONS
  -----------------
  A "regression" is defined as a reported problem affecting 0 or multiple builds.

  Origin           Regressions        Affected  Affected builds by top issues
                 (known + new)  Builds (total)         #1        #2        #3
  ───────────────────────────────────────────────────────────────────────────
  maestro     14 +  14 =    28             293         32        32        30
  ───────────────────────────────────────────────────────────────────────────
  Total       14 +  14 =    28             293


  TOP REGRESSIONS PER ORIGIN
  --------------------------
  maestro:
    #1 (32 occurrences) - implicit conversion from ‘enum <anonymous>’ to ‘enum snt_e’ [-Werro...
      Dashboard: https://d.kernelci.org/issue/maestro:3545b462f99cae0faebbf4cceeb4aa9169b657a4?iv=1
    #2 (32 occurrences) - redefinition of ‘qcom_ice_tz_ops_register’ in drivers/soc/qcom/ice....
      Dashboard: https://d.kernelci.org/issue/maestro:e05688b196f52853ebde9e341ee6f37ebd87b375?iv=1
    #3 (30 occurrences) -  'HMAC_Update' is deprecated [-Wdeprecated-declarations] in crypto/...
      Dashboard: https://d.kernelci.org/issue/maestro:cfb7db7bad026f784ab5093df91515e27c634b34?iv=1
  

  TEST LABS ACTIVITY
  ------------------
  20 labs reported results this week (1 fewer than last week).

  Labs marked with an asterisk (*) are new.

  Lab                    Covered builds   Boots       Tests     Change (tests)
  ────────────────────────────────────────────────────────────────────────────
  aspeed                             40      40           0                  0
  broonie                           619       0      13,078     +7,040 (+117%)
  lava-baylibre                      83     387           0                  0
  lava-broonie                      397     998     588,824   +312,487 (+113%)
  lava-cip                          279     836          98                +98
  lava-clabbe                        31     121           0                  0
  lava-collabora                    564   3,365     318,278     -37,182 (-10%)
  lava-foundriesio                   96      96           0                  0
  lava-kci-qualcomm                 152     768     825,972    +220,498 (+36%)
  lava-kontron                       41      41           0                  0
  lava-nxp                           87      87           0                  0
  lava-pengutronix                  236     557           0                  0
  lava-renesas                       85   1,461           0                  0
  linaro_pull_labs                    0       0           0                  0
  maestro                         5,092       0   1,990,070    -910,781 (-31%)
  microsoft                          85     469      25,382         +816 (+3%)
  opentest-ti                       159   4,116       1,705        +414 (+32%)
  pull-labs-aws-ec2                  79      79          78         -15 (-16%)
  pull-labs-demo                    573   1,309     160,184    +81,799 (+104%)
  syzbot                             61       0          82         +25 (+44%)
  ti-lab                              0       0           0                  0
  ────────────────────────────────────────────────────────────────────────────
  Total                           8,759  14,730   3,923,751     -324,801 (-8%)

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
