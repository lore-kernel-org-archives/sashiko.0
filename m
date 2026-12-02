Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175049;
	b=3i3X3ePkI7THPGuWE+xPa3X2s34y0ivC3FFgnFoxl2/kBjezzqgVyJxdVtExoI72/QYy
	 LNUAvz7DzuUUsHW45W9jnSVHOUGRESc3baoDkjGz4aYFoB1+eWs5CCLzNgEpGg0/ec4Eo
	 mZ/JGp9ZTJIisvdHUtnSPv4hXEb/gk/51q5+mWvSgAOmRSouDAcmvovlBO/6NzS35P81y
	 A7kyTOGkyVXp4MFiEZ3oGwnE8KRWTBkk7fOWkQwvu4Az2KBua4bh1Op3I3UlNmN34oVef
	 Nyh/RFzxkh+/FIZw9luNnGulaoykLkjWnHJri57DyB/7i273++wTSYBc89B05PwAaOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=tUCzRJmOMfzOZ1hWkxfovi9aPkoPyKozlVEMZDO96ik=;
	b=QTtrdz6A9qi/Jzc0YrjkjRDkctguhEmIW+iTASPvHfw0QyALDRalp5aWymeCcjz3JauC
	 vvG0q7N3FM3czxtroDCp/f+7WfgcjqUrvpwBYfr3HLwiUVqs1C0N/Il2Gs0YVncX21Xyx
	 hf27Tg2N6zZ8gI5dvciWUs3j9pdnpynPhpG4zAzofb07lS5YYT9aJoIN41n5DOI2JQSVX
	 tbnTYM3P4lMKi9Nw0ogcso3qLsJMIKchQ/6xCaFYDx594ODR8L3VoADZ6f80C8wkJzXFt
	 vlqoid2BZrgSPe8ap5W7PGEMIWNbBAljPz2Iha0E0yoAvoeL2APTmmGaIIc1lL4Vptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=Zgrvaqh3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F75B606A333
	for <sashiko@lists.linux.dev>; Wed,  2 Dec 2026 01:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=Zgrvaqh3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10ECD1F00927;
	Wed,  2 Dec 2026 01:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796175049; bh=tUCzRJmOMfzOZ1hWkxfovi9aPkoPyKozlVEMZDO96ik=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Zgrvaqh30DENu3Wi3uTYyMeKzcg73cEq1RupVv5+6Iaen3nSKWp7TInjGmp2UqM+A
	 apkzDyc5IaNpv8NaXBhPTRR1AWqYiq1HBRETH9SbWdWOqYqOPVU/9E0HIZJPDdAlUe
	 f6sVJnlrQlBlPVcMlxiW1rmEDOShhEzRC6hO5TJQ=
From: Roman Gushchin <roman.gushchin@linux.dev>
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: roman.gushchin@linux.dev,  sashiko@lists.linux.dev
Subject: Re: sashiko racing with maintainer for the review (duplicate work ?)
In-Reply-To: <c3623718-8783-421a-9051-c2addac5ba9c@oss.qualcomm.com> (Daniel
	Lezcano's message of "Wed, 25 Nov 2026 15:36:29 +0100")
References: <ecb65bde-3d85-40fd-8c6c-782071bfd5be@oss.qualcomm.com>
	<EE7C9947-83A4-4056-97BE-9F26D744E7E0@linux.dev>
	<c3623718-8783-421a-9051-c2addac5ba9c@oss.qualcomm.com>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Wed, 02 Dec 2026 01:30:48 +0000
Message-ID: <7ia4fqwgv587.fsf@castle.c.googlers.com>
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

Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> writes:

> Hi Roman,
>
> we are receiving more and more patches resulting from AI assisted code.
>
> I would like to filter them out based on positive review from
> sashiko. That is pay attention to them when they passed the sashiko
> positive review.
>
> However the mailing list where the patches are sent is shared with
> different maintainers (the linux-pm@ ml) and only me is interested in
> getting an email when a positive review is claimed for a specific
> series.
>
> As I can log in sashiko as a maintainer, it would be nice if I can add
> myself as a positive_review recipient for a specific mailing along
> with a set of criteria (eg. positive_review + I'm in to | cc)
>
> If the result in the patch workflow is not satisfying for any reason,
> I should be able to drop my subscription.
>
> Is it something which make sense ? Or may be it already exist ?

Hi Daniel,

Overall it makes sense to me, I am only a bit afraid of opening this can
of worms of personal preferences (vs mailing-list preferences), because
it might complicate the configuration quite a lot. But if someone will
post a PR implementing it well, I'll be happy to merge it.

Thanks
