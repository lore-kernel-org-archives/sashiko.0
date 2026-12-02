Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175541;
	b=vjWVS69EQdC+wmvvXCFG6+wIiL2vNbjjAIX0I/r1+hvDVPqOCaaPgKyk+Z4qPw3tP9Gl
	 /tlqcWwOPnlbArPQj65NAz3bgNMyk92j4PGLWWgZvBtHdld6tNBcM1JGHbHT7rthLa5bi
	 4hhbTzBZ6754EVY8gMIwnP6QKuaRlMJWGO7mxmlsd5FQsWd2bnkNU0Rrec8la4qNdO/d4
	 LdKfhvtFrzmMx82W7m0HDAyz2eHh5vZSOM8b/UYDmMYkqnemif2zyyiMuW+xXgBEyFQe9
	 3+n+PVXbl/lcLtJUX6nQRmxIwdugS/mUdvsCs/I8/ajgDgUfcn19e2rMv16Df0eSUTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=uvZj6F5toyPAVnv/S0n2T0FhAk51mwj7HBOvjQ6t5PM=;
	b=LxJvZuUsIiQyimo7FfDK2pyX+t7UkYGym9Ecqb1hXtuBSuOk89u0nI7vD0v7qqsHZwbJ
	 +YexurVQTkuqVn9XdPqiMNw9atYugjAhQYxVpV4STrsEu1dLckaDBzkXAD0DOYUkvdiLi
	 0gBV2mDfS8ZwWA5kM4znLNi3/RS7F4coNVz+RVL1noogcCV7aPs7E52WeF/gXG/trv3Ae
	 FSx2f/202wA+JbQtluFhMkkKRw3PeWWxAJIuJdznIpkDR1AvVAxV5Yn7XslZOUnaaphpS
	 +KkjzgQ6e2i4AmucDywpZFIH+SSiBbe7T2o1l1LhocHayBvkt0RvnA08XCNxvo947IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWK3pJbr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAA9606A31A
	for <sashiko@lists.linux.dev>; Wed,  2 Dec 2026 01:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWK3pJbr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0E11F000C1;
	Wed,  2 Dec 2026 01:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796175540;
	bh=uvZj6F5toyPAVnv/S0n2T0FhAk51mwj7HBOvjQ6t5PM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=cWK3pJbr8mJ9OUiSllE5/8rtrH3bQX5B6nSZv7+mj8Z3xvdTbl7sBzGGlnFWBLkts
	 u4bTikqwPOgne1yRQ77Rd1tTLqf5xUPlAxHiwVdDFSypP7mXl2mV4f00z3OC9/bxhW
	 nNjDrQ4IWavIfCSotzB1KLW8eVRFaOXPmSL6swOhtrKJAUH7epnwvniyMkcSsSLYnr
	 5kATip5/lJLfRC0eZeJ4PIHL9sG1QZsV26624Au5CIfnw+Ru/hMojsnqgj/b97AiJp
	 pcMGQk7FsDoqeXyJRPF+EbPPjwQD1+jZcn5jHBnS93lFOlHB4CHuAEBptX8E2aCH1o
	 FIqoXcT8cGCHg==
From: Roman Gushchin <roman@kernel.org>
To: Weijie Yuan <wy@wyuan.org>
Cc: sashiko@lists.linux.dev,  Dongliang Mu <dzm91@hust.edu.cn>,  Alex Shi
 <alexs@kernel.org>,  Yanteng Si <si.yanteng@linux.dev>,  Chen-Yu Yeh
 <chenyou910331@gmail.com>
Subject: Re: Request to enable Sashiko for zh_CN & zh_TW
In-Reply-To: <awV6oyzXeaisqvmS@wyuan.org> (Weijie Yuan's message of "Tue, 24
	Nov 2026 19:53:07 +0800")
References: <awV6oyzXeaisqvmS@wyuan.org>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Wed, 02 Dec 2026 01:39:00 +0000
Message-ID: <7ia41p80v4uj.fsf@castle.c.googlers.com>
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Weijie Yuan <wy@wyuan.org> writes:

> Hi Roman,
>
> With LKML no longer one of the default lists for Documentation
> [3a198413bb71 (docs: submitting-patches: make LKML a list of last
> resort again, 2026-11-13)], our translations directory therefore
> sometimes will possibly lose reviews from Sashiko, as linux-doc list
> does not enable Sashiko.
>
> I've talked with Dongliang Mu about this and we agreed to keep
> Sashiko turning on for our paths, without touching the whole
> linux-doc list:
>
>   Documentation/translations/zh_CN
>   Documentation/translations/zh_TW
>
> I'm not sure that whether Sashiko could be configured for specific
> path like this since it seems that I didn't see any docs for this
> use case. Roman, may I ask that is there any workaround?

Hi!

Sorry for a long reply.

I'd suggest to maybe ask linux-doc maintainers if they are ok to enable
it list-wide? Or create a separate list?
I'm somewhat resistant to create very granular configurations because it
might complicate things very quickly.

Thanks
