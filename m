Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316292;
	b=PIopZKTz/Xth4AclY+Z6/8TSQi0ObDnIRQSiV9b11zm++khRxVmQLr65HFyOkv3LM/SP
	 24KWF9BL0rUGLmqox9C0CbxXs4brapB0iwgrFIIkh9xJYwjjF4E2+ilZ1zvA89X9jwx8n
	 Rv8Shsh4Lz02fn8LiqLekNsUnnb25RrRBayJYgoWKJzNPeWDfyv0y3YGZ/FKa4gcW64wK
	 oUhL+t5ouA0nlU0A1kaikGE/+hxxt+8OMPwq/xcg1KIjHJNAQWZtaqIVkPSmFzQHOe+9R
	 TCEZz3oZx8M51sFef5EeBW+WXBJawNxbRwpF5EbKRPhzQEEQGA7+oFP0f6uQ7+kFVww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316292;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer:Date;
	bh=Jt9U3JygDTTvG9T5/JSrRIPpC3uaOVSX7CZlvMwrfM0=;
	b=r6a11Hx4JBiPHLwr907+03enuF3OWRlD6qtnKIaNqqddZWGohvUweEKCMPETMBbjQ/hF
	 9h76nyafSVUVkfedb4FkjrVGWijrzGct5uEOlNvthYlpsV1gkhdnF3jyjXT7k3axaJsEx
	 WxiiaAomT+SLcrr+82wdFC/OBi0I1WbK6/QJxnVDRE7GmchggjcaNyqVnQkDUKnce4srV
	 k6QoAYOFzpjT8wN7YdaMjhU/Hu3zqNatC58l+xXaLe2PBHEADPBF2MmNtNQt0d6eypmEA
	 XHJ4Fp97Iwt4Z63P40nrX68e1sqhd4Cw8j9z+4i8u23AOg20SJgTuXp4b9dP4LMfBsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6ltV9Ue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB65606A338
	for <kernelci@lists.linux.dev>; Thu,  3 Dec 2026 16:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6ltV9Ue
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E254F1F00930;
	Thu,  3 Dec 2026 16:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316291;
	bh=Jt9U3JygDTTvG9T5/JSrRIPpC3uaOVSX7CZlvMwrfM0=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=e6ltV9Uefxvc1tCrL9WafHc5DCjNG3YcLo9wge/7nByLboo5cjlPw3/Uc+/IOkguH
	 n/Xn37d7pVzpcYsAxPUAldWi0gKq7fyHMkfnQJV1eC/ld31X4tbwipaMXq/wR19uHy
	 u6IQTEoDJxqmulwyuu676h65Vx0TV2IyA45LUHJUUhmhv4BOXMdwTxU/m6hOP7fLr5
	 9j2YuT6qpqnEldNRPFTKKwN7GrrYAt8bq/U9/UDTHiiJLr7JFhDmsYNNvxXAjADKWR
	 8BvJzkgwv3baA8Gf3kCPDZ0yclaxfwOV74D/iG2hJR5DfTy2OuHgei21BxFqKVpln8
	 /SZwt6Fw6SgDw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D863805D97;
	Thu,  3 Dec 2026 16:44:51 +0000 (UTC)
X-Mailing-List: kernelci@lists.linux.dev
List-Id: <kernelci.lists.linux.dev>
List-Post: <mailto:kernelci@lists.linux.dev>
List-Help: <mailto:kernelci+help@lists.linux.dev>
List-Subscribe: <mailto:kernelci+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kernelci+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kernelci+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
From: Bugspray Bot <bugbot@kernel.org>
To: konstantin@linuxfoundation.org, broonie@kernel.org, 
 kernelci@lists.linux.dev, tools@kernel.org
Message-ID: <20261203-b222368-a305a92f2cbb@bugzilla.kernel.org>
In-Reply-To: <aTj6C69JzDUJUVP4@sirena.co.uk>
References: <aTj6C69JzDUJUVP4@sirena.co.uk>
Subject: Re: b4 pr checks for KernelCI results
X-Bugzilla-Product: Tools
X-Bugzilla-Component: Infra
X-Mailer: bugspray 0.1-dev
Date: Thu,  3 Dec 2026 16:44:51 +0000 (UTC)

Hello:

This conversation is now tracked by Kernel.org Bugzilla:
https://bugzilla.kernel.org/show_bug.cgi?id=222368

There is no need to do anything else, just keep talking.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

