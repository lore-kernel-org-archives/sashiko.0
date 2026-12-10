Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867336;
	b=MchXBBrJRH8H5DODemfCjjvc0P2lkSyPyiL811f9WrXSjeBz2HPwMkF6FhRKV2HB+Q8j
	 +l/HN4jhlmnEjGyH4vyTBIGeCk4Lf3nWiS7DU7GdalhJNC8wohsaWDaBp7Xc1Hm9XKax/
	 lHQy67ONQZRX8kzsx261QEaEauOtwxWzsRw9Jf+pcbDOy6+c8h9AxEvUTv/bmvjTxdTuV
	 OhZvcNHXMjkhWXHvKvN+lc/OvvegrMLrYfsiasUnyghkUjHZkdT/pgfuo1ytWZS3x6jwK
	 kRPQPRcCKRUiKvUt95GGCZN6Ox26piJfojHDmB94YIgcH1gz1sgYsmBl7S9KGje2Mtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867336;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Xviw4loM8BIBBq2KAFawFLoCjKtF/pwvejtv9SQbjn0=;
	b=4aHvTNQhwm0FztqE+xKm81WhlrGVOvn5Xo85nfpB11n7hZwMv1fIMrdhFIxqXu8s7Xxf
	 sXJG7WirCgU0pN6BMAikBlKPK9gU1/BekJvRe04iEkbvqFtpC6EwJXMxpqyEePDvWQBPf
	 +Nulv7U2f1skrcF10TgJCN3JJGuIiLSoNB4mYZqP5jPaGwlLauHNDkwq62EuctGdLovsO
	 xe5o37fzRXFQv0F61JqRzxNDY7EIGbUhhv8AX7kZlCXPz0wDDzCe986jNidVHtDdhdRD9
	 uVbq6CoJvFAW44yS2L5cLOQl0p+LzkagXgjrL6UVfnCRGninBt0Ff5dOUyACzqiWQSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bwoLd8NH;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D5C606A31A
	for <sashiko@lists.linux.dev>; Thu, 10 Dec 2026 01:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bwoLd8NH
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796867332; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Xviw4loM8BIBBq2KAFawFLoCjKtF/pwvejtv9SQbjn0=;
	b=bwoLd8NHNrCaKEjQcRFW9wgD7sKKz45+zkSf7VXYPTviaJd+drgCb4wTeUyIYyOLThw5R1OAV8iZjNnMqQF3AeGeYnJxHFnpmLvSJN24LcW6v0N8YJeFuivy4ki2DXTtHbI+vDVPVOhssTnjlN5jqQz1pYr2MqN7HoSnTRgj0Jg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XGv60UO_1796867330;
Received: from 30.221.145.144(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGv60UO_1796867330 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:48:51 +0800
Message-ID: <783bad87-7831-4520-a083-c3d43b9ccbce@linux.alibaba.com>
Date: Thu, 10 Dec 2026 09:48:50 +0800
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
Subject: Re: could you open a ticket for configuring sashiko
To: Roman Gushchin <roman@kernel.org>, Heming Zhao <heming.zhao@suse.com>
Cc: sashiko@lists.linux.dev, roman.gushchin@linux.dev,
 Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>
References: <d2ebd8e8-5110-4c70-a7ce-47b6379d18aa@suse.com>
 <7ia45wx1c436.fsf@castle.c.googlers.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <7ia45wx1c436.fsf@castle.c.googlers.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 9:33 AM, Roman Gushchin wrote:
> Heming Zhao <heming.zhao@suse.com> writes:
> 
>> Hi Roman,
>>
>> I created a PR to enable Sashiko review results for the ocfs2-devel mailing list
>> and the recipients.
>>
>> PS: Joseph, Mark and Joel are the ocfs2 maintainers.
>>
>> PR: https://github.com/sashiko-dev/sashiko/pull/990
> 
> Is everybody fine with this? Should I merge it?
> 

Hi Roman,

Checked the latest policy and you've already merged the request I sent before.

So the current policy is:
reply_to = ["author", "list"]

I think it is enough now.

Thanks,
Joseph
