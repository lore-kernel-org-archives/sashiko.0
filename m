Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183883;
	b=T+uvzGVYv/3cfLdtnUgnBpCmbfr/sS9Ot1bAIt75MS9pNVHcbnBDOjExWfzadeHMiH1v
	 pyzKQ2GbKJJynAMfrkFsdGSjSechpMx+XKpHQelRMuomOpoW/jseMlHItC75b1rWYkApY
	 780j1w/TdXSzCJfobDwpHyReVECwTNJEAxGhayNtKk+eTJ6mew+C1R4u201jnhl5GauQm
	 iQP4JI14K5Zcq68GBhshcwxz6DYkzPM1kwxpglPat5NrK9JkqEe3DoIJL3bKyqEUnPdOb
	 mgkOJiYnHii5FbwwVLKASVXkziTJKodFlCCL6Ew8/G6uEEVUVX6PfQJrZ9pCc4OEmWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183883;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5tYrIi6RX4ssp99eHk8J4nODX0sEQnY/Dj/mHdDd38U=;
	b=L2IdOFjaI4CIBXKXZndY4Osr3NSegcX8WivXvaYNC0OCXfZAxxzjQd6d51YazVXFlhi4
	 KDi/PMoSmv67px6FIae+BNU9flj6Zeo2JW9jVjqirsXrEwx23yxW/cuGyq2NTGGfkH4IF
	 dRERZ+VIYgaOg2dyz2K/Ak8ojlGRCuD7fvbj2926GOGfwa8Pd98QSyc2g7CikyQHuH/A0
	 CnyuJ7K0ynjWJ9YW7Ts+m9oyFHP6aTTCKnWTcev7nyysrkLcmTiyQgV+lAQTOCGM+QPIa
	 GX0UpgLfZB4WmKnFCt1LtYgHBVYaSaSCYosfGMpykY8VkLmFT6daMuCGqwbvgSXnHdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=kjxEY9v2;
	arc=none smtp.remote-ip=91.218.175.170
Received: from mta0.migadu.com (out-170.mta0.migadu.com [91.218.175.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37A6606A31A
	for <sashiko@lists.linux.dev>; Wed,  2 Dec 2026 03:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=kjxEY9v2
X-Envelope-To: sashiko@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=JeMjUyaz1p4TlN3GAD1t42TbS1wv1e1aZj8RRdUHm5o=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796183880; v=1; x=1796788680;
 b=kjxEY9v2P322WnHIci8V2o5uwIuVVVTjC7YWr5ve+nuxKQpJfYdHtUvuWh2+cBkawQIOj76L
 4YYkTWb1b2MDE/hdEZVlMLv10oMJpXS1R8cqq/9eh3NmCKKI2m+xDwYy8iEUI86GleA7lVdcVhp
 YXef9mBySR63t/KlHO+ClVVC4dlS8oWZMFQ8AsbVkaSy802Hhy6yL9puDMYpbyo77MMk6fOR3Wo
 QWjvipOuLXlYYBYlcWcil3WUbh2XoH9QoFtWjBEuXCZPsfaXfGB4+vtuaaOuMbAfBpj6LPeyKRW
 eRqjN63ZjU3F5CuucT+WYc7WoRCWcVQ2bMv6l4j6RDrSg==
X-Envelope-To: sashiko@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3f810eb4c1e6e54f;
	Wed, 02 Dec 2026 03:58:00 +0000
X-Mizu-Trace-ID: 3f810eb4c1e6e54f
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 11:57:53 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Roman Gushchin <roman@kernel.org>
Cc: sashiko@lists.linux.dev, Dongliang Mu <dzm91@hust.edu.cn>,
	Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Chen-Yu Yeh <chenyou910331@gmail.com>
Subject: Re: Request to enable Sashiko for zh_CN & zh_TW
Message-ID: <aw-XQaXS28h9laEb@wyuan.org>
References: <awV6oyzXeaisqvmS@wyuan.org>
 <7ia41p80v4uj.fsf@castle.c.googlers.com>
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7ia41p80v4uj.fsf@castle.c.googlers.com>

On Wed, Dec 02, 2026 at 01:39:00AM +0000, Roman Gushchin wrote:
> Weijie Yuan <wy@wyuan.org> writes:
> 
> > Hi Roman,
> >
> > With LKML no longer one of the default lists for Documentation
> > [3a198413bb71 (docs: submitting-patches: make LKML a list of last
> > resort again, 2026-11-13)], our translations directory therefore
> > sometimes will possibly lose reviews from Sashiko, as linux-doc list
> > does not enable Sashiko.
> >
> > I've talked with Dongliang Mu about this and we agreed to keep
> > Sashiko turning on for our paths, without touching the whole
> > linux-doc list:
> >
> >   Documentation/translations/zh_CN
> >   Documentation/translations/zh_TW
> >
> > I'm not sure that whether Sashiko could be configured for specific
> > path like this since it seems that I didn't see any docs for this
> > use case. Roman, may I ask that is there any workaround?
> 
> Hi!
> 
> Sorry for a long reply.
> 
> I'd suggest to maybe ask linux-doc maintainers if they are ok to enable
> it list-wide? Or create a separate list?

Yes, sure. We'll discuss this soon and then hopefully come back with a
consensus that satisfies everyone.

> I'm somewhat resistant to create very granular configurations because
> it might complicate things very quickly.

Completely understood and agreed. Excessively granular configuration is
likely to backfire. Thanks for bringing back some sanity to me ;-).

Thanks!
