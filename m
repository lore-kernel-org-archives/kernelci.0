Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428931;
	b=OqKrfL7/yUneI+NQGQ4uV4Aio5ePVSb3nkNgaH8WnMkK/DmXSsfdVfnwfhqoLrwqH4cZ
	 4tshFQkPzBS4NVJ/KWkcQoy6fsYAHdDW64ss3wB/gxASRr70ivjX1ht7vd+yokvmXWiM6
	 XbSK8Ug60iUm/pedwIstjJBfDgiTE9Y+TvFt9wKJvD/fJbTZTXqPeNrAASl6kaUCXVw44
	 e6MEDl5Oy1xu/w+MNt8bnUb1XkJrWyQqdEMNE+1KxZXUax4FyLDyGG9TRiOALVz9g7GHb
	 NynvI4j2y8tI2RNGqnjVhwhruvBCHQtD4nyTZ+IcYzPFqZBYL5BpeGMxfnTpvpqXY5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Date:
	 Message-ID;
	bh=2+in2Ikf3HbImioDtc9I4pZNm/XLxPs5E0q17Rpz/8c=;
	b=wxCuBawKcUkO41oF3dYydwsmZSlp1JdI6DPeR2oMqNxes7yqiuoVR5wJk6h+7WzBkpNJ
	 60557bEy1lDeg9rajiZjRgMd/3vnawCg59IiyK+9hvYKIOBRNBAraWoNfvJ7iXC9VtDDj
	 nnBRWko2n6+xsYvxbRmm1VSszqs5/22OsjxQx11Uoyi/fwO/6Ii4iV05PReB5vctzYXXl
	 IQ2OR2jDGRLYKB6QHM0RWUi7aYlcpAL6sGBs8zZHPgmZXLf+mlartIASPFrgjm5X64Qw4
	 HZmpQiNVZr1F+Yv9XpLzqfT0ETrTXi679832V0HREUCO4vEADLVuPpRwe3rByYESULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=MUbSlmtr;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE88606A322
	for <kernelci@lists.linux.dev>; Sat,  5 Dec 2026 00:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE88606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=MUbSlmtr
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2881379c88.1
        for <kernelci@lists.linux.dev>; Fri, 04 Dec 2026 16:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796428930; x=1797033730; darn=lists.linux.dev;
        h=message-id:date:cc:to:from:subject:content-transfer-encoding
         :mime-version:content-type:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2+in2Ikf3HbImioDtc9I4pZNm/XLxPs5E0q17Rpz/8c=;
        b=MUbSlmtrVZWWR0g0IUSgPIZ2Sz7PTH3EuVSSDRgTbQdEC+HkCu4aflrQRAKXE5BnU/
         dzNAvd+x1plqe2lYUWRq/UGsAZOBQLV343PnWVP83qebio8bKWyViVZx+VZkptn0V+io
         vbVJYA2tDVfwA6DnGMz3g6Tgj436FRk8naM4mERIy7Pqe7VVu/5GIjPIBO+cMb39CaF0
         En4oKHXFyWCpeU5wYJgGrLE688aycLoeb25sXSbV/nrIBHNh45WrE9zzmco4vPTlbRkn
         Tz/r2KbUbgNinry9ZmK/6JQd01tzFlmSgCZdw6vhymANwBd38UMn3JKcxB+es7ehhkGa
         bMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428930; x=1797033730;
        h=message-id:date:cc:to:from:subject:content-transfer-encoding
         :mime-version:content-type:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2+in2Ikf3HbImioDtc9I4pZNm/XLxPs5E0q17Rpz/8c=;
        b=CQCiFX94YV64/6Ajx/8tEVN1D+/Q6vGGm5asPif8TmPUzJxNWw+w5RZ0WWUydPa5VY
         WaVcg1frBYXOin5BIUa2gvxnTcSAWAXC2o4e3vUwdBz2cmXj8bMM2+CHPtmjOpQzidzA
         WAdDUZVbigwaoa7NsHirb+VwzmMX1vo5l55DgWwZtOKGknm+1mdPqUAXb7/uIrGBnJd9
         kX/0GLLgA6fBCkdIPxVK4zVoB8VzWSLzSOYHVrz6/NCl1KSGnWlWdPG0ecDkJvYkE116
         E214UTj4KkpFPXCgQvuZzj2Tu4TaJUISGfl0E97DvroX2bJja2SfUQGOQFPrYIeNNm3y
         1yBg==
X-Gm-Message-State: AB4q+uFp9g9X9SpBf+0hcbsay6yPsafkti1mO27d//toiHscAtEJJKc3
	WFinYtrRpSkKP1y/tnu3NNyp5/xzVbwRORx+tdsP1G1Rw5zDylx10d3y3XKdGxVzGxRSuvDyK9H
	ChlEJ
X-Gm-Gg: AZFdTZfmzjB+2Fla9vc/7miKNnEz/NsimHvzfbm8EnBONEmBRuDsbwkTN+YBUBI2wmZ
	L95A4YQhZMoCdwdY6caLu/yC1HJ6TKDICDWF3TcxvQsntzZ2eU/TIEKdGRzUMHG5Lwmn/ZfiVwl
	ysynmTkrr1p/PNnavmBf3wSMAQLSqx7KPclcvSw93cXldhlFA+bt7B+1Gx7/8xPgengh8QG99lC
	X6M8q0CdnD/RSPD3IUVwSrnUdhxGAZAw1zKX+SFAGMYXNr69Ib0NvH1CRzLTHWs9QIxt7V1FUxS
	UJu1Pt+aXJAZQELj++81z2YekDD/tAp7twimkXSDyNeNofqSbsfqGnYpnoH/EcTKWWEChL5Ky+1
	b98OX+VwFxBwExLxowj6tLBhqrVqr+SgKjsStF3GZmVq6/BvJCuQ0cmL7kBcaMKHRDqd2Rbrmtk
	0GkT24wTowfHKKw/uVTrxvhGElkXtDrWp5Br5t2a8Eg5zD02TpNQLJRAGxllbMmojmEHgdXl8LD
	YJQTeklnSfSL/PiUNCI3IErBwcKx0zx6B2Va9VqbA/Iu7v23xGqO74nGYlf+ttl8hZgIy1mm8so
	z2z+0INAfWyxLkWUODOVKw==
X-Received: by 2002:a05:693c:8108:b0:386:a1ae:6762 with SMTP id 5a478bee46e88-38752204559mr3085834eec.36.1796428929571;
        Fri, 04 Dec 2026 16:02:09 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm11887696eec.12.2026.12.04.16.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:02:08 -0800 (PST)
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
Subject: KernelCI Metrics Report - 2026-12-05 00:00 UTC
From: KernelCI bot <bot@kernelci.org>
To: kernelci@lists.linux.dev
Cc: kernelci-results@groups.io
Date: Sat, 05 Dec 2026 00:02:08 -0000
Message-ID: <179642892856.608877.16519521115808136037@52d83ede7c60>

KernelCI Metrics Summary
========================
Period: 2026-11-28 00:00 UTC to 2026-12-04 23:59 UTC

  Trees monitored, Checkouts, Builds, and Tests are project-wide.

  COVERAGE
  --------
                   This week  Last week          Change
                   ─────────  ─────────  ──────────────
  Trees monitored         35         33              +2
  Checkouts            7,552      5,820   +1,732 (+30%)
  Builds              18,030     16,848    +1,182 (+7%)
  Tests            4,116,155  4,217,118  -100,963 (-2%)


  BUILD REGRESSIONS
  -----------------
  A "regression" is defined as a reported problem affecting 0 or multiple builds.

  Origin           Regressions        Affected  Affected builds by top issues
                 (known + new)  Builds (total)         #1        #2        #3
  ───────────────────────────────────────────────────────────────────────────
  maestro     18 +  12 =    30             677        123        93        84
  ───────────────────────────────────────────────────────────────────────────
  Total       18 +  12 =    30             677


  TOP REGRESSIONS PER ORIGIN
  --------------------------
  maestro:
    #1 (123 occurrences) - shift count is negative [-Werror,-Wshift-count-negative] in drivers...
      Dashboard: https://d.kernelci.org/issue/maestro:387e4029f9bd25161adf07834959ca20e200368d?iv=1
    #2 (93 occurrences) - in expansion of macro ‘GENMASK’ in drivers/irqchip/irq-gic-v3-its.o...
      Dashboard: https://d.kernelci.org/issue/maestro:58544cbfea1990a1c721b80698132b14fe1b74df?iv=1
    #3 (84 occurrences) - Lexical error: Unexpected 'R9A06G032_RST_MIIC' in arch/arm/boot/dts...
      Dashboard: https://d.kernelci.org/issue/maestro:642fc1580494a67b44f119f0d3792e740a1cccd8?iv=1
  

  TEST LABS ACTIVITY
  ------------------
  19 labs reported results this week (unchanged from last week).

  Labs marked with an asterisk (*) are new.

  Lab                    Covered builds   Boots       Tests    Change (tests)
  ───────────────────────────────────────────────────────────────────────────
  aspeed                             41      41           0                 0
  broonie                         1,583       0       5,276        -224 (-4%)
  lava-broonie                      463     732     160,206    -67,435 (-30%)
  lava-cip                          696   2,176         276      +141 (+104%)
  lava-clabbe                        34     224           0                 0
  lava-collabora                  1,041   4,667     331,138     -23,427 (-7%)
  lava-foundriesio                  183     183           0                 0
  lava-kci-qualcomm                 139     629     524,307   +185,330 (+55%)
  lava-kontron                      135     135           0                 0
  lava-nxp *                         59      59           0                 0
  lava-pengutronix                  396   1,026           0                 0
  lava-renesas                       85   1,517           0                 0
  linaro_pull_labs                    0       0           0                 0
  maestro                         6,151       0   2,848,589       +6,304 (0%)
  microsoft                          59     323      15,829      -1,270 (-7%)
  opentest-ti                        95   2,471         863       -117 (-12%)
  pull-labs-aws-ec2                  71      71          71        -10 (-12%)
  pull-labs-demo                  1,266   2,252     213,023   -168,152 (-44%)
  syzbot                             43       0          71        -22 (-24%)
  riscv                               0       0           0   -31,744 (-100%)
  ───────────────────────────────────────────────────────────────────────────
  Total                          12,540  16,506   4,099,649    -100,626 (-2%)

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
