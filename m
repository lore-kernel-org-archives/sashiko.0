Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345045;
	b=wB4ZJqrd+e7H1tHdANCoZhJe4gMQzIHlzvPrD6ZoGH6LWkKnAaTqDXPmRLxz7qIpG3GU
	 hAhqbWNViWUy3SJtiIy9pu7J8ShF84PRmi2K/EdBKMVJV7XaaEJzlZ9T6mzMOX+Rmq5gv
	 26IzQT4nykuHXXehf4CFTXgCjyVY1ojWsl6i4wTBieUKHn+8zL/5RiXPGNR/yXqinMrV3
	 Osa8pP0bA3uZbqqJHKjXvFJJWmIPqxzfLN2+OwL/hcfPzNuQ1F6WKnB+4g56aAfSZA1Xx
	 y36E/o517gUHDNWQ5Z7t+isH5z/MxyAkqajR5pw7HL0XiQJGp8QRLcs43hJ2RUIRUTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9BCgvJ2EETtuKd5kIQIUQdQ5fVo+obwMMM6pYLa+Gl4=;
	b=48eJMt9V7gWnTPfQWOnVeH/UP6Sng5/GkEFxdycLvwXJp/TgZSP6PK+7U2uzzuMaJpyj
	 MjjReOVVS2ZfBGn2kyNVfw73KXjofYtk5ByAdmT6eTUKhEPIeHbA2udWoyezzO+k6Q+xp
	 5e3klzmMghnBedlPzlsLuJs6GU48DCT/Zjmcz3z+T7U62EIZ+4Huv+LnBQsHPd04XqkMX
	 oZ0GwR2A+Re/lS3X6IBq2/Ybnn8BjpSVGBagNCXypF2OXQm3J6Xw8Rruh/yRsTV6MMzWP
	 zDjcZddTRKfPEVtN4P6C1N+FuRUH1tgiLkyGi7ySPtBw0aQV6O/bUR/b+orA6yDGwcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YV+KTJJw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A152606A322
	for <sashiko@lists.linux.dev>; Fri,  4 Dec 2026 00:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YV+KTJJw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A083B1F000C2;
	Fri,  4 Dec 2026 00:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796345044;
	bh=9BCgvJ2EETtuKd5kIQIUQdQ5fVo+obwMMM6pYLa+Gl4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=YV+KTJJwOBpVnqjTXwPILyuk/eFNpyz4jNEDdHz261eUq+EwWEgVJJo8tMAUEWq5O
	 Gi4Xne2b7gCr6EtCBM6zFejhgDFR2BKVJ1sjacXnZn8tphHzHXPEOGhNkIXMlXDcmv
	 veJKZRqk55wpwaJatQnl5yRG47JvKbS4QdV5la/1LMSkB6LogH2S0ZYtaCmKi6p5C8
	 215tm4diDW1PKXlNt3x+Cca40/QhmL5daO7DvZi7DVLCix2833l622axO22DfrEnC+
	 mOFkIsbJDc0to1QKgLjSxZPQkp3c8DEZcW67vIiQDWiTGj5VyoZVPH4BMZ28N/4V47
	 n9cRi1Z8+Zj+g==
From: Roman Gushchin <roman@kernel.org>
To: Paulo Alcantara <pc@manguebit.org>
Cc: Stefan Metzmacher <metze@samba.org>,  Namjae Jeon
 <linkinjeon@kernel.org>,  Roman Gushchin <roman.gushchin@linux.dev>,
  sashiko@lists.linux.dev
Subject: Re: Fwd: [PATCH 0/3] RDMA/cma: reject a pending IB/RoCE connect in
 rdma_disconnect()
In-Reply-To: <4938508f8c4c862a43b0674a07c44123@manguebit.org> (Paulo
	Alcantara's message of "Wed, 02 Dec 2026 11:46:42 -0300")
References: <sashiko-outbox-245836@kernel.org>
	<90c481a1-9d53-4f2f-937d-c59121942673@samba.org>
	<4938508f8c4c862a43b0674a07c44123@manguebit.org>
User-Agent: mu4e 1.12.15; emacs 30.2
Date: Fri, 04 Dec 2026 00:44:04 +0000
Message-ID: <7ia48q25ho2z.fsf@castle.c.googlers.com>
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Paulo Alcantara <pc@manguebit.org> writes:

> Hi metze,
>
> Stefan Metzmacher <metze@samba.org> writes:
>
>> I'm wondering if linux-cifs should also have similar setting
>> for sashiko like linux-rdma. I find it useful to get the report
>> by mail, it also means it's obvious that a vN+1 posting is needed.
>> before starting to review.
>>
>> What do you think?
>
> Yes, I find it very useful, too.
>
> Roman, could you please set up
>
>         linux-cifs@vger.kernel.org
>
> to receive sashiko's review over email?

Sure, done. Will roll out it tomorrow.

Thanks

>
> Thanks.
>
>> -------- Weitergeleitete Nachricht --------
>> Betreff: Re: [PATCH 0/3] RDMA/cma: reject a pending IB/RoCE connect in r=
dma_disconnect()
>> Datum: Wed, 02 Dec 2026 13:02:23 +0000
>> Von: sashiko-bot@kernel.org
>> Antwort an: sashiko-reviews@lists.linux.dev
>> An: Stefan Metzmacher <metze@samba.org>
>> Kopie (CC): linux-rdma@vger.kernel.org
>>
>> Sashiko has finished reviewing this 3-patch series:
>>
>> - Patch 1: no issues found.
>> - Patch 2 ("RDMA/cm: add ib_cm_reject_pending_connect()"): 1 potential
>>    issue (1 High)
>> - Patch 3 ("RDMA/cma: reject a pending IB/RoCE connect in rdma_d..."): 4
>>    potential issues (1 High, 2 Medium, 1 Low)
>>
>> Detailed reviews have been sent as separate replies to patches 2 and 3.
>>
>> --=20
>> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796215022=
.git.metze@samba.org
