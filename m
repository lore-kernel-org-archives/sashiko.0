Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174696;
	b=pJ+ig3ERgMuNUnf2/IFb8fP4fC9EiIy3TkJO96GCjdMYzC0ShKij7j/sTs3eDkhy65RN
	 YylS1ul4WxMP/NIjtRPj0Vxu2R3P7Pmof36giODVkYR/s0o5GVXSsA2SPkRZSMUh9lHwo
	 hOrrhDXmvmI1ZHjJPjV/pcedwK3+RD/3kAZGt3UZ6rApy9Ln8zCqob9zw1JyY3iAeiDbr
	 M7dFyXSJa1gSlm0FizffH4lGyG+2bfI3IznXRbi7P3neQfNVi1NPxRswTIy4h09bicRKg
	 PEmbJz+Tus/B5eqNx846pqw4Ca5y0zaf9qz1bPY0qp7ih2eGyHDQ/voCDstpV55yqxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=YGyMDEQ5O4F76a0f1Lj9ctSY1xxxA38/7yIffDEgnMw=;
	b=dowL5fKBWTjS8IJ/ka7LgEO51YKfNjYi0/DVOAAuiXg+WaqIhX1V+xwet9tAwNEdEAaD
	 FJqxVNrYI0XdpolOV0yFp+JuAqyqWzIZJpOsepOIv5YYj3uwDQk4+lPYIOYsDsSmo7XK1
	 S+t7WLdiZh25EZHCJ6iMO8+S7WjIXUW4lbFgLYkdyT5Yz8B0azLQVnKQru1q4wSagDNxb
	 voSd/ItPYn+nLjDZg6UJBZ+jbXL3vae2DWMiInjSqOTzoIOeftLxwzfevEt+lnrWjrPId
	 Kt86d9JU+mi4iBIM3FnM/GTm3Fk210FD1HilfdwXBU7ZV+54Qb0Wckt8L78lAWlw+7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKR+Sw+r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42FA606A31A
	for <sashiko@lists.linux.dev>; Wed,  2 Dec 2026 01:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKR+Sw+r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7472E1F000C1;
	Wed,  2 Dec 2026 01:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796174696;
	bh=YGyMDEQ5O4F76a0f1Lj9ctSY1xxxA38/7yIffDEgnMw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=dKR+Sw+raCYwfjApXHuitXQyZXWarK+qT4U1/Qrp1yxm8exiZRGDtlPQG4NruAb6z
	 c+EbYO/3QXb8RpVAwXiZKjGiFBwSDyRgcJvCoIuGhwQlgZ7xxNT4iXmuV1ZRaky1A0
	 vPtMlIgeijvCulwpTH0Oet4sSle4n+xCxhoBmQzsC8hUpMOOPB3QixyXc/KiJ1yQas
	 eN9xi1elvBdpVVKRloH8WI6YCghA2nNsSSABa/Cr0ujbpTdOd3AmYaovWqYlp1WIQh
	 OIDWV+Rfdq/GLtQITLpax0FW+rgmMH0ajDa/N6VV98KkJP5lkJumgvyKEl6JKLvdXE
	 5vv2FfhOWmfqg==
From: Roman Gushchin <roman@kernel.org>
To: Naman Jain <namjain@linux.microsoft.com>
Cc: sashiko@lists.linux.dev,  roman.gushchin@linux.dev
Subject: Re: Request for Sashiko bug triage/comment access (Hyper-V subsystem)
In-Reply-To: <774837f1-6ef0-49fe-9031-852a5a2ff536@linux.microsoft.com> (Naman
	Jain's message of "Mon, 30 Nov 2026 09:51:29 +0530")
References: <774837f1-6ef0-49fe-9031-852a5a2ff536@linux.microsoft.com>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Wed, 02 Dec 2026 01:24:56 +0000
Message-ID: <7ia4wlpsv5hz.fsf@castle.c.googlers.com>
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

Naman Jain <namjain@linux.microsoft.com> writes:

> Hi Roman and Sashiko team,
>
> I am a Linux kernel developer working on the Hyper-V subsystem, and I
> have been assigned a bug reported by Sashiko
> (https://sashiko.dev/#/bug/linux-a5793dcd-bdc2-4b4d-b067-250de398bc53).
>
> Could you please authorize my email address
> (namjain@linux.microsoft.com) so I can log in to sashiko.dev to comment
> on and triage this bug, as well as future Hyper-V issues reported by
> Sashiko?

Hello Naman,

assigned bugs should work now, but for the rest, please, send an email
with corresponding maintainers in cc or please ask them to send a
corresponding PR. I rely on maintainers to decide who they want to
delegate.
