Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046893;
	b=tZkxUaLGAM4xGQnU09YbEBDmUdFTqN7vLau2FYAUwi7nCbRtvURhA5gp1i4vnEHhLDtv
	 MTYUPRhAfmeYMvCjai6xovEjDNPVyJ91R87/u5t4d427HymaH/UF4QrGzyv0xzYiNxPk1
	 m0vUa24llEsNY8CfXO+OFQfxUF7PvfgvvTtg52oDNaDAZu5wHuwUhpGjJHzyf+I8zuN5P
	 FlJWfiVkX3O50+cFa69R0EP59T8Rc6CnSitlJDUqU8ySz3gJ1jHwsHjvPPmUBQ1iOcqSb
	 bTPywauxqXzbuP5K53kI86vv4cqtn9ntUwXaMbBRqt7oK/B2nJqQDLwAgC391LES8HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ySA+ZkI9snSXVeOIEsH8uT52nNzW95G7b2N2I/nrTd4=;
	b=p+beu2jkn4yrylNRkUdca0Ed9hZEu1L+pf3avyDaMRgx/wvjVsRA6lR+TeFUbjFMpu79
	 yar2MUlHkdS+U9n0uLJdMe0wN+6Mdfcl+nIfU2qRtzl8o+eL/yoQlm+0y9GpUBCY9v/VI
	 l83sD9vXT5t52Nn+fL0GCX3VfrMpmkcVC7c5S7+H465ugRthpOYoctz4JtGDDzhGyB9o8
	 qf9OsrY1hcD67GTozCloPqtp5pUvygb2vJj+HmC9YlT3H6EOkvbevK0KaqxsALYwX+qr7
	 MjAE/QkWnI501Pw842/Y6/oRv1W913uGyjUI8fAUmT4itbruujezDGNHX2Ccs4ZwnJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pm4rfQdZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWayWyU1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0D3606A329
	for <kernelci@lists.linux.dev>; Mon, 30 Nov 2026 13:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0D3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pm4rfQdZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWayWyU1
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD82Qw3096658
	for <kernelci@lists.linux.dev>; Mon, 30 Nov 2026 13:54:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ySA+ZkI9snSXVeOIEsH8uT52nNzW95G7b2N2I/nrTd4=; b=pm4rfQdZSeh6feu2
	ljQgYrzM6+1S7codY0BExQZQoSE7wPvLpj9ZJIQm7wBNrjvXecEY5/nWG/9nXQzO
	uljdi2Yv2ZXWO1x8LFUfP73x7JUI/WqHqitf3jPFFZwBzcOXfWAlS09zMoy+aI8G
	YBGzSqIf3yI67JMBN/1UzoXGZSpEcSPjfNG6I+3JX2wlnp9N70Rgv4cRYGvQu/C2
	d5l+fXgWxzjkOuBVrXTu2ZxRMN+s4B/u2e96Inuf7pUeLg/5q6j64X1PC6OJg5tp
	hO6RSlvFM7AOqMs75stXnNNhi18bRAEJrRJAUoMenEdyOQO+oBr+7WNuqSQ3KpT7
	TZtJ0Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8d3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kernelci@lists.linux.dev>; Mon, 30 Nov 2026 13:54:52 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso10616761cf.1
        for <kernelci@lists.linux.dev>; Mon, 30 Nov 2026 05:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796046891; x=1796651691; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ySA+ZkI9snSXVeOIEsH8uT52nNzW95G7b2N2I/nrTd4=;
        b=VWayWyU18p5SLTT3+9bpA3AkV8z9HJsJT3HOviX4agovvOM3gkfuOq6VcWFi694tiP
         q7H2w/5kRJNJZn1fMyYJavHFnbCYlbpP8mAfkSmxXx4WFSNNsT6QdHdGvz1DkAjX6ZCa
         Pba5q9VGxggLGeqLJoMXtTTKebXlKp6rxsVmL3Mwu3jB9KwT4HCL0ISHXCyCuVYCgsNP
         0M2UunAuqs96TmUKQoNMDsADNsAyVXaj3p14eSAlBuog0oa5s1CXsEtuPjI7AoFxgQZi
         llfvD7Zck0Je3NM1xA4L0m04i1bbhTn8ceEIzw7ec9TGTUVvVvlnigfM3ZvkpbHUU8Tb
         52JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046891; x=1796651691;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ySA+ZkI9snSXVeOIEsH8uT52nNzW95G7b2N2I/nrTd4=;
        b=G3Yo9mcjJV/y54DQnTFIeebsvL0mivHorjHbeCTgydkYiTc8T+dDMXsD1/ysWThgTZ
         9WmKoJiAs2Rw/L/sAusbDIwjMYLIzzGnzxL9YtiicATNmQLplbGkenwy292b+baKr/1R
         gDyg7R8UitSHNZAuvRoDI0FNq+3HUrVgBrn51+FVmEfjCwWd3vqhr399voepi7B4tST+
         JvyQmDZJVESr1Ke2xyeTfSBvRKJGLvyhV5g6hrwulabvjS+Di/SjFkma0C9znphuZbx/
         OOVEpofQnmb5qvHFIYe1Slxz0Ms32nISOWv0J8NX4oZVFCKQf6ZC2uL7kLaLLNe0rDWU
         dPuA==
X-Forwarded-Encrypted: i=1; AL+hErHUl2oNDKv8QaZKKOcnrfLh/c8son6ksgmZxWKi6vLx/mmq/G+QJpLa4JRrqgaB5B+tun0QPBeV6g==@lists.linux.dev
X-Gm-Message-State: APuU4Z+9jNcxpm1pvAgoX7rD1oE6yzZuwRCbLsbSUs8YIHPViEFv8h81
	wXnRwfKIFlSmmFd3rV7cVPUF75gxXfwUalO1qL6KbuVeTpwC/h9TRtbTpaSCHAEJYKJfiplJVRm
	A717PgUOoHPAyO9AHIZg4D7aJzWV29FMBLta0Vj1PG39WBwxDnN0VYYxgBFM+9Q==
X-Gm-Gg: AZFdTZeh8mlqhaFNg/qZH0jnUpMFWT0bkR8owKrV0/C1SMfpXvQvre5QRYVPWDSQyk/
	CtudQDvLC5PmItSUjrdqM5OgoSHXM+laDcxmZOh1WM4hCUejdifA5uyNfaepXBAgmiVjUAHQAbb
	0gfdsFhW7Ub2MtYsRDT1tF9+DU9EZYfytDIqBL6DiQxy2XjfAjugNpff9YXYt1gIORNkHWRZfFb
	DPY8YRBTnpYPow2r+TTeHlYNTWxMd4LI0xU33pszSf2soJYLTMHA/ZQbGyab8hKSlRavqACUqyv
	I9Ui7z2ezQfwmj1058LMwomdor0Vyr6wUvnUs2hV38MZRiy+CnY/zOqvxJDJFswI2avX2sdoWSz
	QB6aer5aML7ZIKpipr4aBjw6ajPJmHba/zekRkH88xzLj+JLm4OWkCwwMGSF/jxrBah7KNvo=
X-Received: by 2002:a05:620a:5636:b0:949:436e:45f1 with SMTP id af79cd13be357-949ba6c7b41mr6283035685a.0.1796046891605;
        Mon, 30 Nov 2026 05:54:51 -0800 (PST)
X-Received: by 2002:a05:620a:5636:b0:949:436e:45f1 with SMTP id af79cd13be357-949ba6c7b41mr6283030485a.0.1796046891073;
        Mon, 30 Nov 2026 05:54:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeca8dsm1180483466b.75.2026.11.30.05.54.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:54:50 -0800 (PST)
Message-ID: <7d88296f-faaf-402a-aa2b-b7eba349cd2a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:54:47 +0100
X-Mailing-List: kernelci@lists.linux.dev
List-Id: <kernelci.lists.linux.dev>
List-Post: <mailto:kernelci@lists.linux.dev>
List-Help: <mailto:kernelci+help@lists.linux.dev>
List-Subscribe: <mailto:kernelci+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernelci+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernelci+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: qcom: sm8750: Mark the watchdog as reserved
To: Sasha Levin <sashal@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Komal Bajaj <komal.bajaj@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, kernelci@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261126150048.2221469-1-sashal@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126150048.2221469-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NSBTYWx0ZWRfX5ifxXmdCKlnw
 Nuo+bKfHXqlzhSKNqJn9qOZGyMOnCHf1jIdnGSw+J0Jlvifv8bXp87GCXUiP2YrgDXlbzzT2zhi
 AgKGeB/iojnV3AxiONqaz+vlTwxuqew=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d802c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=U0zfkUukAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=JWYu-kJdx9C9BxPK35UA:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=rXRU1dkEVDZ1dOovDhQH:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NSBTYWx0ZWRfXxkNdPn+yNpve
 lI5vGBViVGd+CO93PA1b/4rjXDkiWoEnVEoP34XkZXf/6Cuc00imGWXjTwQAvcFek8DBjjpwkyL
 d1w1//UsniTGOhDfoLcvpv/8RE+EXxZ2Jkuub2Kg1R7WoK1QsYGzpL+ha9rc7uB9IbBa0JOtMJR
 BPO/MBImbTvbBsBuZ46G5WKdPyMcMMXRM8npx9wLmxSmznk+53PCM1NAH5tqxV2Bcysmo5Neoy5
 fb/ll6V1/wVscOlvjqqZPEXTvEycpEZaQus7KdOqGOf8urn9t24OtCN/XIGIVZIK0H6WSTAdJVb
 V8ZlUpuINs5E6GCmfuDoEL1/tJHvd/HtaY0Zw0Uoug3dlAhIRV5xQ0V5DV39h1i1fuKyBCJrd/0
 qzAHlxSg62sx/N4/JGXeCyekCfZWzhBsBemrLzPotL7AQvWCaizbTlbVqbKI8nQxsnEELGltg5M
 rtPyXmTNKhD2AAfukzA==
X-Proofpoint-GUID: 2ejdPBZuesctM6HyeVRnA_Gu-tls5L1d
X-Proofpoint-ORIG-GUID: 2ejdPBZuesctM6HyeVRnA_Gu-tls5L1d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300055

On 11/26/26 4:00 PM, Sasha Levin wrote:
> Since next-20261110 the SM8750 MTP in KernelCI panics during boot when
> qcom_wdt probes:
> 
>   Internal error: synchronous external abort: 0000000096000010 [#1] SMP
>   pc : qcom_wdt_probe+0x374/0x460 [qcom_wdt]
>   Kernel panic - not syncing: synchronous external abort: Fatal exception
> 
> The node has no "sram" property, so qcom_wdt_get_bootstatus() reads
> WDT_STS, and that first watchdog MMIO read takes the external abort.
> The MTP runs the Gunyah hypervisor, which owns the APSS watchdog, as on
> SM8650.
> 
> Mark the node reserved, as commit 4f8202061737 ("arm64: dts: qcom:
> sm8650: Add watchdog node") does for SM8650. This also lets qcom_scm
> register the Gunyah watchdog, which it skips while a "qcom,kpss-wdt"
> node is available.
> 
> Fixes: 6554c11efd6d ("arm64: dts: qcom: sm8750: Add watchdog node")
> Link: https://files.kernelci.org/qualcomm/baseline-arm64-qualcomm-6b071ff5286e1965ecb6e758/log.txt.gz
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> Built sm8750-mtp.dtb and sm8750-qrd.dtb on top of arm64-for-7.5 (W=1),
> not tested on hardware.

I think the following should be able to make it work too:

https://lore.kernel.org/linux-arm-msm/20261109-qcom-scm-gunyah-uid-v1-1-2776343f9a3b@gmail.com/

Konrad
