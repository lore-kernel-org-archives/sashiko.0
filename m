Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866772;
	b=yliFqQ2PjhcyKplS96eyyo3Li8WfJD2eUe08R/Z0n9IJ3vy44mYhQ/0b60zmPRNE4I99
	 xvzhDuFbqoMBDML6pqqolrX+9oMrSurZ6uJK2ou6ml2SxQz5BTkvAnUXSg3NYUB7IKr+I
	 DSM0keR3pqOsCttDqdNFGWLGRbESzNSaxxNlDdmBL87fhJF14D8SefqTXbXc2ZrLh7Kip
	 QrXsVStdb4rXw2mmJNmF0zdNxNu18v/2CY4qtVVYoK6XWlyEKWZAJbDMtP5mlRP86pRSj
	 ABr9YvtWchtVBlCprUoOxQH/m5IrmlMebxyBpwXqrJ3vheguoDIrYjmfpuClhlWSTrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866772;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=8q1NA/8G26okg+DeIB9W5Xg3fR4+alFse98HeLyr97M=;
	b=RoexYrpVMv21xenFDhRlMJ5EnZL0BLCNTj/SaJfDbtBrmV9/aWkRxAD7sdFDr7fJHSra
	 RF4n7i37ZVYGVKTBOhDLWEoLU5/McFr5MNHQMokJRfQHJmOoGUIq2VJt716YkotefJhEH
	 ap1lHVSS9DSZBkRrKGxKRFaV5RWiqztgu8FkiqRSsbLe8rG8urC3H+bG7fCKB8ZMxiS/I
	 upvbJk/iBliMS7wv7NHSYETrGRmLRsLiaDBzP4IJOXy0RNvZgFGOv7UTcfCif49C7bMJn
	 hx529tkiAJkvrW1DrrXyYveLAeOAPuHVvIb5L3bqCT2aUnRqEd25JHgpHlVZ6ON7ARg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anpvXsmE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBEA606A327
	for <sashiko@lists.linux.dev>; Thu, 10 Dec 2026 01:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anpvXsmE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DEF31F0092B;
	Thu, 10 Dec 2026 01:39:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866772;
	bh=8q1NA/8G26okg+DeIB9W5Xg3fR4+alFse98HeLyr97M=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=anpvXsmEAC6K2a4/hmBWRWA7N8UcGL2si+t6fwngg28jzJ0lZCQRzAlQwrTgryndf
	 QfNKeavQ2xjymlyGQ3Yc3U2LsKNgRcnfcgvDYPznpUbguPKWilSUrG/zQ6YA64sV+f
	 pgbWjqS7IrOF0MC+CKjNfaIl3yoLmefTg9SVtIbm8mTrEAsZa+820nZZ1dMR33tRlp
	 Ev2dLTtH+k6HjvueNox54UVmxqy20NKLfjqaC392VqkqtfwyJzViJaet8OIQYRRuEs
	 iVxYN3VNum0+YWT7HntQc0zkQZ0SRyZRndfMJgjo4Oho4WKbiIYpv7Ewxp5kBumjQX
	 U3SLS9NABRdBA==
From: Roman Gushchin <roman@kernel.org>
To: Stefan Metzmacher <metze@samba.org>
Cc: Paulo Alcantara <pc@manguebit.org>,  Namjae Jeon
 <linkinjeon@kernel.org>,  Roman Gushchin <roman.gushchin@linux.dev>,
  sashiko@lists.linux.dev
Subject: Re: Fwd: [PATCH 0/3] RDMA/cma: reject a pending IB/RoCE connect in
 rdma_disconnect()
In-Reply-To: <d85bfa62-ae92-427d-9f4d-b93e445612d9@samba.org> (Stefan
	Metzmacher's message of "Fri, 4 Dec 2026 09:59:34 +0100")
References: <sashiko-outbox-245836@kernel.org>
	<90c481a1-9d53-4f2f-937d-c59121942673@samba.org>
	<4938508f8c4c862a43b0674a07c44123@manguebit.org>
	<7ia48q25ho2z.fsf@castle.c.googlers.com>
	<d85bfa62-ae92-427d-9f4d-b93e445612d9@samba.org>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Thu, 10 Dec 2026 01:39:31 +0000
Message-ID: <7ia4o6atap7w.fsf@castle.c.googlers.com>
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

Stefan Metzmacher <metze@samba.org> writes:

> Hi Roman,
>
>>> Stefan Metzmacher <metze@samba.org> writes:
>>>
>>>> I'm wondering if linux-cifs should also have similar setting
>>>> for sashiko like linux-rdma. I find it useful to get the report
>>>> by mail, it also means it's obvious that a vN+1 posting is needed.
>>>> before starting to review.
>>>>
>>>> What do you think?
>>>
>>> Yes, I find it very useful, too.
>>>
>>> Roman, could you please set up
>>>
>>>          linux-cifs@vger.kernel.org
>>>
>>> to receive sashiko's review over email?
>> Sure, done. Will roll out it tomorrow.
>
> Thanks!
>
> So far I'm able to see bugs found by sashiko for the smbdirect code,
> most likely because I'm listed there as reviewer.
>
> Would it be possible that I can get access to the smb client and server bugs,
> while not listed on the specific MAINTAINERS sections
> (and I prefer to not being listed as reviewer there)
>
> If there's an easy have to archive that, it would be great,
> if not that's also fine.
>
> metze

Hello!

I can grant you access if there is an explicit ack from corresponding
maintainers. Please, send an email with me and them in cc and ask them
to confirm.

Thank you!
