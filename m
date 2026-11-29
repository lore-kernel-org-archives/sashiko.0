Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924575;
	b=4GtLCfr3YiyNQyY96FU3/WzewacmqSvN4dfkvjf2LTsZx+/RuN8fG9eHCQOuqirhzKnR
	 +WBYJ0wS0BMUkq7SnQTpB9LZYRLzxz252f5Z8Z0bsb84IlcxgVNsSNuWQCVYxjBpn8AkY
	 ZGVf2aGPtDghSy/Ku1bux/zq3mDAoEuhYIX5YYvTwoNIFmv9Sxsm6k4lyrPVvtJpHRmaz
	 32urS041CKOKDuhjwcn1RlYaVkLdE7JCvoGe4IdTPt3KV8vu+w8KSqnbWkOdY/yTH2B2T
	 cqPT88rzrmmza2KmfB465voCNO4Sa5rNqGv3TmYc1M5lRNf0gYwxPBq8mtwYJB5vZuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Hv8f0aVzyXe0K2VIe4XpBEDzh5JdtrNoBdZTaQ1+K8k=;
	b=VU3Il+aslAT65fosCK9Ows4rl9cB+ujIX944lbdBBKPxFWi5NqfJntzQbB8QeIcR3u0g
	 AT5HK3Yo4bJ980Cmbc4i7fGlTQJ+wH8QvZ0yh6rk/l3PYOARc3q29wSYM1pwZojhzU7H7
	 xu5TGt2h+w82q0Dz18uKt1C92ws8J4abYI62j65pDbbmimfNfUWGMjP/DXN7dT7t8HcYX
	 ghhOuuLN8G87zCWV0TrQZSb6z6/zXTdELsXYCi66jTPCF+it3LE7vNDibPd+K8VBfgt0h
	 pPpsuuJpVcukKRv+BhBgqXtu1ivbG6H3NGZKdd54h7TB2AkOmUAq60J6OjTvX6vY3SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=In8z78Q+;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E940606A31C
	for <sashiko@lists.linux.dev>; Sun, 29 Nov 2026 03:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E940606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=In8z78Q+
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3862cc30b3aso2187932eec.0
        for <sashiko@lists.linux.dev>; Sat, 28 Nov 2026 19:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924574; x=1796529374; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hv8f0aVzyXe0K2VIe4XpBEDzh5JdtrNoBdZTaQ1+K8k=;
        b=In8z78Q+nNKOLux3uph+ZI/fmJ0TeXsPWTkJ2miO7f/LhE4/4tZSqXmDYtdKvfeUwF
         w9QNBvcPMJe4lQf2ApwrGU7AR3d5TgN3ZesFwMflViaujWkife6puaGwl4Yh2LTvhGfi
         raS2XrEwz0vGBjibcLZQC7LeT8DEousC30mLwaxEPaxP4spd/R2UAWWltjOv0XHj1pe1
         d19ZmmYdrE78uHU2uaMifQ8NNazC+lV3utExjOm16AYfVGietYB3hsSTyiISlw0PMEq5
         urivn485ci2pjGtrM6gKrMQqS+W2TJ90H6ginyA4dZfGKiAW4nQEltMFRFJNjV/aBvKw
         WFbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924574; x=1796529374;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hv8f0aVzyXe0K2VIe4XpBEDzh5JdtrNoBdZTaQ1+K8k=;
        b=v2XSWC+cLPi5a2ysQ4n6DCG2aL3q3uAFSAOKtLAtWswz7y1s3/NYKchVCE01Y9b760
         FK1j4R6G0JnW5NoP6ckirM99wDaZxkVaayC+qHjz2vVnDTGNexAebGkISf9M9DCeZs6c
         N7QQodlXZvDB9l6dL8iJJ0dyACSPrmZ6+LLrD7RVSTcS9Z/a/i7iue/4pVDm/71DSS7p
         YN21jxaqMMfcnS8zW+2xQiJ20DBqwM5at2P9RlhfJm+wUnyd5WmwLzJ/izf71I2o+Oil
         IvL87HXVnDmrjA2FNQEijLHWm6Ahkj3EWZ8380F/BLpXOCfWa+3siUZK8CEMaBboXaJp
         j2Aw==
X-Forwarded-Encrypted: i=1; AL+hErFFqcdP9I/BHvDuqxByRBHMiCAvpYIUOhI0EBcIHMd6GFer5v7rd+xl74PeAlspCCWKjvuGi6D6@lists.linux.dev
X-Gm-Message-State: APuU4Z+7kayieZeJ+O5xQLKNjdZOojINwVsTC5uBAQ+Se7sE81Boj/me
	GMEfDrjsbBaGq4/ylv1UAXG47pKXBqkNzVH3OK22j8sCcE+Zc15YArdN
X-Gm-Gg: AZFdTZc7ac7E/Gs3Gdn/iTMXS1T+S4c3e2TnehfTqdDhX75Zriw5Dyg17OWpUfd58Uh
	Nki5NfwKG+laPCjevR4NMA+Ss09X5Y9W21iq4aINdgtZ2c4aEnDtYHZsJTkSkNqMNTyKsgssvX3
	Y+Gr30uCUNI8A9MxdxrN3IxEXtETlW+m+HkaaQF8/brqd7Mi8lVaCkQqkhyu1/wkRLyQ2U7iXmB
	JqyJZO/BrPSFof1uWEyM6tZk3IfzlGKj2+Gy01UZCnzQHTgkLL2WojjQdBCjfEu9gBM1nlfPEFI
	VmZpPirdb2+kYwLYKdBPJ2NJbQ6Z7mkNMe3KFX2rOTYDMB2nIsC0jWvRBDotmom4xWQbcbruN55
	b6HtK0mUjeIa/FQKVXfN4QI9B8/X7rcGzFP6lY8YDhJz/INH9a3lg032sxilVUC1uykhGY6Frxz
	gf8Es2VsUtE9S96kezlMt80vglD32A8b9gxgqgIn1grRpa07slk2rPj5rEKsnQ/9Lgks2n0hpCZ
	9RpHGvG5cY/1RHD2XpdzWG9ebRkwRfRAr8/eiAA1cxXGBFABSNmzWWnB/pgqpMXQE20sky7/AWA
	Rw401fHbjazsjxMsDQAWnBKqne2PH4/tr+NcAB6cUzmZ
X-Received: by 2002:a05:7300:ff48:b0:385:3595:5e87 with SMTP id 5a478bee46e88-3856fd5b5damr28040684eec.16.1795924574205;
        Sat, 28 Nov 2026 19:56:14 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:72::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm102325598eec.5.2026.11.28.19.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:56:13 -0800 (PST)
Date: Sat, 28 Nov 2026 19:56:09 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: "kuba@kernel.org" <kuba@kernel.org>, netdev@vger.kernel.org,
	sashiko@lists.linux.dev
Subject: Re: [BUG] netdev-ai Sashiko instance failing to fetch threads
 (Failed)
Message-ID: <awuiWdX9IgN4UGsG@devvm16445.scu0.facebook.com>
References: <90f997b8-9862-41f2-9577-f935fad75041.ref@yahoo.com>
 <90f997b8-9862-41f2-9577-f935fad75041@yahoo.com>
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
In-Reply-To: <90f997b8-9862-41f2-9577-f935fad75041@yahoo.com>

On 11/28, Mieczyslaw Nalewaj wrote:
> Hi Jakub,
> 
> It looks like the netdev-ai Sashiko instance (https://netdev-ai.bots.linux.dev/sashiko/) at linux.dev is currently failing to fetch incoming threads from the mailing list (while the main sashiko.dev instance is working fine).
> All recent entries are stuck in the "Fetching thread ..." state and immediately end up with "0/0 Failed" (author: unknown).
> Recent examples from today (2026-11-28):
> • 20261128080700.3828378-1-kuniyu@google.com
> • 20261128083639.1404522-1-yuyanghuang@google.com
> • 20261127-mptcp-cmason-fixes-v4-0-3f393ea8c48d@kernel.org
> 
> Could you take a look at the fetcher service / logs on netdev-ai?

Looks like lore is returning 403 due to missing user agent. I have
fixed/patched and re-triggered all 80-ish failed series. Will check
tomorrow to see if anything good came out of it.
