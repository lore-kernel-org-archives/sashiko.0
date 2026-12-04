Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374785;
	b=QXSbVIQm0xd9MN7fa8fgYDupIQ1025tiCjh12frcAY49W7ImkRgTTFkKgnMd665kjsq5
	 S/kq1OnfPNT9Rjh1BsUUJrvkQE78TWzmiMJes1bOe/xpYpwRfSOnQhi/0YX9pCuH3MYzb
	 RuMifeQNYI2eCIQbiM5+FdQ3sUF+KDod1Y1zYyH+UV10y/s0sAXEPJYFQMDdB3rc0DRJ3
	 D3b1PhmcBzUf2g4HnGUFEtLLuGR8S3FeWm87TQVwOlS04bWmqeSxior5574XdGh2PXROx
	 HwrsN/Swc73YKZux8yC/EQ2tFSpUGTJsxqq7iwVWwv/YwIgFRfVZUbcjRaSJBCifiMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374785;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8DaJzaqzXUU8UuqXuUP3Ux0e5tRlGWAcB+q+uNyDaOg=;
	b=1VJW6TnZhk7mzydsG8ioZLKoMwhIKFU2c/+SLtDS9uhHynj0aEfmn0k5u3cevisDcDrz
	 dMOEA4vwuYC1VWXcbWY/F0NBOoSmh4Le4cKgNEgph+hXmX8a3almmgu4CEXCh9N+NymJL
	 8eou1723jsuWMPyBDN8cCWLvDraR49En/6+dClPuClU4c4QMgo8KPUnty3DUuaoydxyjz
	 MQrUtczFOsGpCr9RUiNF9VBNwGMP8Bjzh47IzUpJLvMO1/Grlp0lRk6QBChyk3ShjTFB1
	 eEI9rJHkPEBIzZtJV3dkDVshb/E4DrYz3JPHuPMzmqekGK9AMNXZGlOD5RubgQ/niLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=cHnFY+8x;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE0D606A32C
	for <sashiko@lists.linux.dev>; Fri,  4 Dec 2026 08:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE0D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=cHnFY+8x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=8DaJzaqzXUU8UuqXuUP3Ux0e5tRlGWAcB+q+uNyDaOg=; b=cHnFY+8x5WFQlV295gaeJTb9tU
	J5BjT9HmxFmx2hqTgSj1Ac7wfo98YDwisZttsyJptA8kN97gODp87k1IgR5ae/ziUvw7yZAYob0cH
	ARNVbOaXJlrw6OHvHeHiEKpXNo0kZDzBka8u5oOkz+SLU8CbCukdqsMEZs+EjD/VAsQJh/K65aH3k
	eiSd4CI+HCbkoH6iLm4zPNhn+2D87uLbJog9WDTXnF8DmNJqzqyzqet0JfMCmKD2NUJxUKpd0zYdv
	uZZB15SRFfU5/GA9nxM0ShEzgiyFOCIuWRWd0MpEmOuAgbesMArzdxYtzCAKFCpR0E7/s+72+av8m
	L3Tvs81LAnBJl63oEko2c+goLu0XlFXEU/9HfIo3xB2/73NOfUjX6aspiAsj3BslH6mboIYxK7NcV
	V1HVtsO2jp7OulWXFpQoirjzxoodeSsYHzAxFHyh/CZGYbVCco50ySAu/duPrMYkvc/taeTCobCyP
	PS0r9kX9tTFbIaXHbbm5Kug5;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xZP8g-00000000FKb-41V0;
	Fri, 04 Dec 2026 08:59:35 +0000
Message-ID: <d85bfa62-ae92-427d-9f4d-b93e445612d9@samba.org>
Date: Fri, 4 Dec 2026 09:59:34 +0100
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Fwd: [PATCH 0/3] RDMA/cma: reject a pending IB/RoCE connect in
 rdma_disconnect()
To: Roman Gushchin <roman@kernel.org>, Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, sashiko@lists.linux.dev
References: <sashiko-outbox-245836@kernel.org>
 <90c481a1-9d53-4f2f-937d-c59121942673@samba.org>
 <4938508f8c4c862a43b0674a07c44123@manguebit.org>
 <7ia48q25ho2z.fsf@castle.c.googlers.com>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <7ia48q25ho2z.fsf@castle.c.googlers.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Roman,

>> Stefan Metzmacher <metze@samba.org> writes:
>>
>>> I'm wondering if linux-cifs should also have similar setting
>>> for sashiko like linux-rdma. I find it useful to get the report
>>> by mail, it also means it's obvious that a vN+1 posting is needed.
>>> before starting to review.
>>>
>>> What do you think?
>>
>> Yes, I find it very useful, too.
>>
>> Roman, could you please set up
>>
>>          linux-cifs@vger.kernel.org
>>
>> to receive sashiko's review over email?
> 
> Sure, done. Will roll out it tomorrow.

Thanks!

So far I'm able to see bugs found by sashiko for the smbdirect code,
most likely because I'm listed there as reviewer.

Would it be possible that I can get access to the smb client and server bugs,
while not listed on the specific MAINTAINERS sections
(and I prefer to not being listed as reviewer there)

If there's an easy have to archive that, it would be great,
if not that's also fine.

metze
