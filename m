Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345069;
	b=ykp8hmbGPmSX0TMIpiOdVNp5RKQ3l7dJRemAEvdbLlJjgNE1QWizvcdRgDeIMjvQFcrs
	 chdDrd5b8QQNznZBBH9B7y+nKkqdlp/pnI47k6YWDx/LuoUwqZTjXhvrvYqegnc47xPO8
	 cIf+y4S5fPH+FqHV3gOVjc6dtP5aZo6UJB7KLzGUZ24tiv0BAAAz14qb/B1cNQGLzJgvO
	 /yt9JmqLYH67UY2RQ5BvHOQOr8TO354qErBoKIku970WvrKI2wRW687iO4VNtPfoC+tcO
	 vDkYMzzs8DrAAwcXHd8o/WJpuTecknhcZ4gJhrWF69tZAFBkHxPO7PiyBDOq6YFCTEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345069;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=OnlPmtbSzP/NX7nN+0cHuMmI1ITmS0ZHvglKcHFMk8s=;
	b=4lxq9cQQ1tNMfQibUA2Im9BRqn9/gq1g6EeQEEWGp8BbU2G+A+RwCXFvkSiIE/nsaAZ+
	 Ixz67jhhWvrfzcnsy1mE7206iPhXCFlyHaemUUw7YEXnIl7ZMVIwzw/KFezMmRieI/0PE
	 idfg9Ye73T0PSuq7QKv8QyRm1GkI6EmP01mOs+44UFWPUOOjkzBofBELMYR+QoUetiGck
	 h6JmOz/5egpsIs29xzilflvVqRyMH5dz0T+lKwgsCouIWM0kP9bwtG+4v+lj6H8OerLnU
	 kbR2I3D+VGMoPe1amCwhEyD0zogc7+Orm7gr+rZzw+fq2DS+bXriz8EuaHGH07jWHGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=JjxLQqdj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBBDF606A322
	for <sashiko@lists.linux.dev>; Fri,  4 Dec 2026 00:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=JjxLQqdj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 692791F000C2;
	Fri,  4 Dec 2026 00:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796345068; bh=OnlPmtbSzP/NX7nN+0cHuMmI1ITmS0ZHvglKcHFMk8s=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=JjxLQqdjwOCMOlsYfM2X9+yd3jdRQ5ygV+/fAbWOgB6g3JLwqEaDyZwrkEagbmfm3
	 UMJz8h40MdMIBuhwRjyH6/ANp+THXP6FcM6THVzR15IlWsBsb6xpkiHdNd+GRZC06g
	 pTWJA8Dme/2clsl4ctOoJgToFpWQknLrosUhSwOE=
From: Roman Gushchin <roman.gushchin@linux.dev>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,  sashiko@lists.linux.dev,
  Hyunchul Lee <hyc.lee@gmail.com>,  Baolin Liu <liubaolin12138@163.com>,
  Baolin Liu <liubaolin@kylinos.cn>,  Sungjong Seo
 <sj1557.seo@samsung.com>,  "Yuezhang.Mo" <Yuezhang.Mo@sony.com>
Subject: Re: Request for Sashiko Reviews of NTFS and exFAT Mailing List Patches
In-Reply-To: <CAKYAXd8fRTPDB=zyMk9sa5dCPveKsOkLWVTTySwjLzupq+jSPg@mail.gmail.com>
	(Namjae Jeon's message of "Thu, 3 Dec 2026 09:05:54 +0900")
References: <CAKYAXd8fRTPDB=zyMk9sa5dCPveKsOkLWVTTySwjLzupq+jSPg@mail.gmail.com>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Fri, 04 Dec 2026 00:44:28 +0000
Message-ID: <7ia4zeulg9hv.fsf@castle.c.googlers.com>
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

Namjae Jeon <linkinjeon@kernel.org> writes:

> Hi Roman,
>
> Could you please enable Sashiko reviews for patches submitted to the
> NTFS and exFAT mailing lists?
>
> exfat@lists.linux.dev
> ntfs@lists.linux.dev
>
> It would be helpful to receive a review report by email for each patch
> series, including any issues Sashiko identifies. Please let me know if
> you need any more information.

Sure, done. Will roll it out tomorrow.

Thanks
>
> Thanks!
