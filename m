Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795976770;
	b=bZjN7pr2hlYE/YsBmY3QM07+uQ1vX24fgzR/i5KsDgl1RgRDic5pp6KXoNtGquFaFNxm
	 t7vqZcV7cxnkryX5NdMXV1g6OzXALUD+zJ3+vH6JDpb7UjvVrlaaJqwepU49+hFmEws5X
	 1oZdolmnhylW8pfMPA3/F42IdrgiuusT+mswYGWOT/jz3YpEWWVnCw6dk9e2XlurvmMBN
	 0gjiIpdyRf0qzooA8yW0NeA8TvnATgZZeamms0K3ZntQuefvlzxPKaypSqxdKi1EM85tJ
	 /4zVodZZmqtk/piYW1jA6RQ31F/mPI6x4R4ZpUnVTN3s2ry3x14MVCjeKIYT+OK6QKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=ivcb9wuRArh25WU93x99Ec2ap4Q3L13R78HzLH6Z3WU=;
	b=gpvchqdvv2CfydJciqIbJHUGOlySJXhm1FoWhAqW867VuVC+fjwKuimcrMg6/CbbOiEZ
	 G/YLWPGbUXeW+pUHYul58QrkJlC797AolYcD7uGFLCKmfhAO4U3pr1BeaDg0Y1RsQxu4b
	 YN8Lw4cTkz9M3f989iB0uuWb+C5yoFTHgqKtY6Gh8YQ9F/L602+j0se7fGjDw0w/9912i
	 UMVt0nDHDPQ+iKBD0a9JQCdZ4vJGL1lwEIapRh4eUUKi+Rj1gFy3qDMIoVV87kSNswie3
	 o1LvxNkvOBXfMr7q43MA5kyC+6xUXyPH11tPRaPSK3JZ11ptqUCKRBMLWELINIXiLMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huuK9h36;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22ED606A336
	for <sashiko@lists.linux.dev>; Sun, 29 Nov 2026 18:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B22ED606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huuK9h36
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1f4d19so2503522eec.0
        for <sashiko@lists.linux.dev>; Sun, 29 Nov 2026 10:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795976769; x=1796581569; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ivcb9wuRArh25WU93x99Ec2ap4Q3L13R78HzLH6Z3WU=;
        b=huuK9h36Mtm0V/pgjUF1T60WT2NZ6jI1Bwcs3u6HUosjAITutHpkkJprECpMPTIvu7
         S++vvTekgDdQT36ZkbmNU2IdmkIW+mRfXz9VvIiY4/cz8xr5fyyfLpsr/YubXjTw/477
         xNVqBqqDVkjF0AcqW4GZvMHZe3racVKetsKHngoWs6fmAiRUePlUcwn/ww6ePE0SvN+x
         J71SmpnZmUkQKQ78xEi2IlUiMdXrED/djx31SH9+AfQPNwWUUs29oTAVMsqVUGS3StR8
         HPkWP9tN+sDP2UIHtTMwEsjxbCkTSeG1AvBST51M3dMkzhINbptb36a+4QvEL1L1625N
         NNvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795976769; x=1796581569;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ivcb9wuRArh25WU93x99Ec2ap4Q3L13R78HzLH6Z3WU=;
        b=zCu6oufDwgdUr/bsXJ6wA+5rddU71xBDcVV0N0AH7XOS4NyUo5RLAv1CiHC2KEEynT
         tkbrDfKU7eL69tx3ybdDEVDdKacG6Zx60M+fSAP16kmjIFdp3zqbh3A6LNgfwbinG7D1
         AykSPA141wWWzy1UoLGmxVYZSRQkXcGqLUBU0BrZueiIW8ZL6LCVJlhEb1BjV00GmzgE
         mXuvPmpC0SgG1MC730PJl4x63860FzGEZgH1IlYOjozav6EgkwFNpnZlBACAqptR1z+2
         sv5sWxQ1d0jonpAAVLKQdXdGhl/FyDGvf1+Q9aY4CHXjYU6mR9D4WgCIsQl78cJ0nYr4
         5eaQ==
X-Forwarded-Encrypted: i=1; AL+hErElhoeP1/nnaDS0x1Lsi9taMMAIcP/b33M4tjzLYxJ17Rh4hMWDk5NWo5Poii2/9/pY9soXL7UA@lists.linux.dev
X-Gm-Message-State: APuU4Z/BiOR/77kcCESKu/diNCTRV+MZ503DC+Fk9hYhpclbDW//ymkZ
	eZ/gbkE2Uvayfgf7+F4rN6KOJdLiFWEB1Jcz43M9vs7vIrtHMxkdb6HXuXZy8RY81ls=
X-Gm-Gg: AZFdTZewcwkJEPTsgGOADketb/ORQQPIKhboTIu93BadhifkYnCLPvlNaoPvWNtc90J
	O5yACaXCg8+N9ReLXDvwtnKZrzA7VDVxDOKsrnJHsgvWEeXZ6Cvw06/4Pftb13gKCmtA4Hy8VE+
	teP232BTZnA/Ye3ye3s1mZNx55H5+xoQJXrmmwz/suj5DxFPsZj8jxf+jPg6igtyhdNOXFeEmvK
	Tv4P7mT96Tl31DTYbjMphUusKGjeazCt8t3ss+BjdlLOKCeK9XT6Y5rBvKEiwRykC+roy8a9xjz
	3sxs1eozkAqpZKkPruo6RF38/UAfX3x342QUqJUG9+aFrH+VF5LE5wWOdYsqNESFQtCE1Q+Mp39
	i/Z2c0+9Ni3Yr9RC8OCzP4slGKgDvvkZyUC6APjAI4HyPZmtWn/2TvgaHyiqf/nqGycZooE5uIz
	iIbmlpK0mkBeP2T7LicoBucNJXKMxJFcgyghxC9SZSUWzZaflso/zcjVjMaZUoXruo20xr09Kjx
	JOJEq6/cL4nqXpzq20gdUHvSZ4wSWtWeQcWbD04gjtGiEY+inUZGBTfWKVRoYQpeZHE26EUOhoL
	xb7RGEbmiD6yYO0LQr/rcwQ=
X-Received: by 2002:a05:7301:d183:b0:386:a728:6c11 with SMTP id 5a478bee46e88-386a72872d3mr24724909eec.17.1795976768754;
        Sun, 29 Nov 2026 10:26:08 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6c::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm90811491eec.15.2026.11.29.10.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:26:08 -0800 (PST)
Date: Sun, 29 Nov 2026 10:24:32 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: "kuba@kernel.org" <kuba@kernel.org>, netdev@vger.kernel.org, 
	sashiko@lists.linux.dev
Subject: Re: [BUG] netdev-ai Sashiko instance failing to fetch threads
 (Failed)
Message-ID: <awxtxa4_T73zqxPA@devvm16445.scu0.facebook.com>
References: <90f997b8-9862-41f2-9577-f935fad75041.ref@yahoo.com>
 <90f997b8-9862-41f2-9577-f935fad75041@yahoo.com>
 <awuiWdX9IgN4UGsG@devvm16445.scu0.facebook.com>
 <b223f6f6-d210-42d4-a31f-604a9bbbbada@yahoo.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b223f6f6-d210-42d4-a31f-604a9bbbbada@yahoo.com>

On 11/29, Mieczyslaw Nalewaj wrote:
> On 11/29/2026 4:56 AM, Stanislav Fomichev wrote:
> > On 11/28, Mieczyslaw Nalewaj wrote:
> >> Hi Jakub,
> >>
> >> It looks like the netdev-ai Sashiko instance (https://netdev-ai.bots.linux.dev/sashiko/) at linux.dev is currently failing to fetch incoming threads from the mailing list (while the main sashiko.dev instance is working fine).
> >> All recent entries are stuck in the "Fetching thread ..." state and immediately end up with "0/0 Failed" (author: unknown).
> >> Recent examples from today (2026-11-28):
> >> • 20261128080700.3828378-1-kuniyu@google.com
> >> • 20261128083639.1404522-1-yuyanghuang@google.com
> >> • 20261127-mptcp-cmason-fixes-v4-0-3f393ea8c48d@kernel.org
> >>
> >> Could you take a look at the fetcher service / logs on netdev-ai?
> > 
> > Looks like lore is returning 403 due to missing user agent. I have
> > fixed/patched and re-triggered all 80-ish failed series. Will check
> > tomorrow to see if anything good came out of it.
> 
> 
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261129020508.70428-1-zhaogongyi%252540bytedance.com%40sashiko.local remains to be retried.

Please ignore it, it is a left over from me trying to fix the real one:
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261129020508.70428-1-zhaogongyi%40bytedance.com
