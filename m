Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866382;
	b=HGKUTEifaraeQw2EgqXmgJX97Xwakftu7THWU8KH6mdgSfWDZ5OUUlYx6aGYtp9rk1nH
	 Jc0w3cJnTVX5wSSLTYXAV9FOy/y0yvBOrql8wfbZoL+uWEp0fjpIo/cfecwDSY2JTGOss
	 3QSg+VD8ia/npr+XMXxYi5xhAMZ0JkQGe5hJNkJBeFaRDHK8PxU1yXGzd0WndYPWGxp9/
	 5/38CV1wVr3aNvNdep9gCgzdCEMITSUVw9EkPqhncghmD6CDwTDruXn/AZVUWSNU3GGrA
	 bEXTjcvP3mo6DxnLNFZVwV1CBzBCw8THIvyKdvDmqQ0rsJERP28Hpn32Stz4PA5UCaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=GwmpyGeADXovImm44govvbOYw9TS7rM82N8SgXE3WOA=;
	b=JXw7iGLACZAYBtu70lxHIC+X/PtA8DcDlnFzX6grk7V8MoB32ke/nQEHJ5BSRKWnpr61
	 +KzAz+wGaNrqS+7Swiy50Cxr2oYFsdgwZY1/RXb843qHeFjpq55sBOQyFRPIdgsoipbzb
	 BleL5xEpggDSZ/ClD3dMBbg+i5Sy0iGvxgVpoerVQTkqfpU3uI5u663T1FkFCuZMmTWpB
	 2N6Pm5ZAV7mKM7aphxPzlGvmWaSo8taJGNydANsU4UDMnmEsUmOX9QFi/MM5fVfg26b/T
	 39PpGpBRClzkKhVfj0Ow/XVSp0nCFDmydg6TgWJrRCIJRblJy5fZ7Vjmisph8Yfx6kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Setgt9Gw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCB5606A31D
	for <sashiko@lists.linux.dev>; Thu, 10 Dec 2026 01:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Setgt9Gw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD6771F0092B;
	Thu, 10 Dec 2026 01:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866382;
	bh=GwmpyGeADXovImm44govvbOYw9TS7rM82N8SgXE3WOA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Setgt9GwO4IiRCEv1PYQAKqyayc8qcsU7VXn35a2yF2fmpNa/iQAFF1vE0TLbwlbp
	 NfRLtB8IPvHoMv9nxDwFTuB1Fgmfbqa8rKo5OGfcOSxIoYiUdDy+83gxAhuabi+LjX
	 Ms4R9EeFFgftWtMMEVm3qs3X+DMnRFpAABvMS2iBkYwJkDJpRd3NPU8cFRRQRloq/r
	 uxXix0aJZsOwdqageEAe/oA8gJvd+9ibRIK9o+tMeoCajXsv1gNzhQJecBmBG5hFgK
	 5eZIJ+63NsykyCXlH9S3oRt+iVRAz5PRRCHP9Lx23bQVOadIcXy+ib3jxRsdl4Kt5U
	 58G+wGtqY+lew==
From: Roman Gushchin <roman@kernel.org>
To: Heming Zhao <heming.zhao@suse.com>
Cc: sashiko@lists.linux.dev,  Joseph Qi <joseph.qi@linux.alibaba.com>,
  roman.gushchin@linux.dev,  Mark Fasheh <mark@fasheh.com>,  Joel Becker
 <jlbec@evilplan.org>
Subject: Re: could you open a ticket for configuring sashiko
In-Reply-To: <d2ebd8e8-5110-4c70-a7ce-47b6379d18aa@suse.com> (Heming Zhao's
	message of "Fri, 4 Dec 2026 00:10:43 +0800")
References: <d2ebd8e8-5110-4c70-a7ce-47b6379d18aa@suse.com>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Thu, 10 Dec 2026 01:33:01 +0000
Message-ID: <7ia45wx1c436.fsf@castle.c.googlers.com>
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

Heming Zhao <heming.zhao@suse.com> writes:

> Hi Roman,
>
> I created a PR to enable Sashiko review results for the ocfs2-devel mailing list
> and the recipients.
>
> PS: Joseph, Mark and Joel are the ocfs2 maintainers.
>
> PR: https://github.com/sashiko-dev/sashiko/pull/990

Is everybody fine with this? Should I merge it?

Thanks
