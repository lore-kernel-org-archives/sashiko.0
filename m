Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867998;
	b=u3KnXwFMAUi9Kqdwjt7nztewPDsVS+zcO9HKDT1mo7VNkVaZ5V4zBMpUPh79FBRnoJb5
	 /L1jKkgrdJRSAsYIpbD30SLFjy99H8+yyPn/oyMrPWceVCc0hwBhNLkyL2aAZ6SdqclFE
	 fZqTd8Wn5lMQPMDo0KNra9K8fTrADw6EgvOeY1WdlZGyXHi1GYWlC/upL98EWltRdVTLp
	 twE2lYKuXgQHYToEMbTj3LCqxrdkz40o2wVbfBIz6zeVKNQOmbfv8pDu4uY3mR7e9HaXG
	 4D2B2DRB9PV5jfTBUUJFCle1AXrrSolViuObo3DKWQWWczBYQoEe79bwGxZjdIFpSZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TqR7auisKeyFL1juC7w8TbcFmY3b1WmDTUnGTHeLePU=;
	b=ZhnpF6HkzymeEpUM866a/LM8ZlV6In0QzZRMwk/1frsn8JGT8ETmPLrRRru8JHXCOu0I
	 GRBDa2G35OPz/8e7j6PL6QAY4AkFy+wirpJIOuJiMirfLcvo7+ELj4ONSJh6swsVs/5Xw
	 /eyK0YLE9TrMBKQnXnovf/NMCLObSfqTJ0SaVvjxqHpnb1vAesotOYjuslZtT0vUGG+Z2
	 LpabRwMwsR57aJxcIOjFu1yWh7R6BZtAhm/mzSOzKeC0PDpM4WWN+WvWAZZi4ELmdNiu5
	 Qj8DMwOtxgf6SljxP0zjks3yvDiL/BmJ7RGlJ01aw3+LLdk3TNw0OpHPaNrBQuoet5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=fasheh.com;
	spf=none smtp.mailfrom=fasheh.com;
	dkim=pass header.d=fasheh.com header.i=@fasheh.com header.a=rsa-sha256 header.s=google header.b=OtsZxLNu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217C5606A31D
	for <sashiko@lists.linux.dev>; Thu, 10 Dec 2026 01:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fasheh.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=fasheh.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fasheh.com header.i=@fasheh.com header.a=rsa-sha256 header.s=google header.b=OtsZxLNu
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-537548b811aso968041cf.3
        for <sashiko@lists.linux.dev>; Wed, 09 Dec 2026 17:59:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867997; cv=none;
        d=google.com; s=arc-20260327;
        b=jdUGSUsXjUZe/YkFzE8aZKJnWxisL2eudt5KGBd6yb14sL20I2+HiBNHbbmoKlxBOP
         UC6CuQb/7dQNJPRpoMJhGmQH+0e+eyWMM27kFwssJE2agn7Ws67vbNR3ffqPKlURodB9
         imFd9dSRHIPYWGlQ/UJe306a/tqSuJwi9zvGDZOovO3iOi7sKdL/CuCZqqdCPeG4cNRu
         PB4cfueMhOV3SjfoF1K9Hj8Nzbci2sDiWWtJEpcdVqqt3572ZNcWkcmvg+KtWYnTfrKx
         di+kI/NwEkpJ8XA/MB+9kC02n91axiHD/aOHUflA7eg6Pbw0D2adi+gOO3tRqIZfItsy
         9C8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TqR7auisKeyFL1juC7w8TbcFmY3b1WmDTUnGTHeLePU=;
        fh=c8Relf3kZ3m6tgikucry+VaIi2bG8IzjenhShVYub1A=;
        b=n8GgrlM8RhWXj5+4Uwc2hkJ42KBUxbQlDMONiwn7IIOxgw1H6vNbHamfMq/T2ckE0f
         dBZCT22LeiKxMiasz47kMQzqBU4LCouLw8zIXrKmVCYbdOIjnQb+NzgKN0eJ/AGYeI62
         Nai/W04bZjZKVfES6aaXU/EIxDB6zXJ/CjVSCobj4oz3yu/J60RWT2WXPUDAh248j+Zu
         H0miow+sIgTi3t4z+UnfRJ2LRMXp4wBKswJBL8IyO84tHq107LZV/ObPnwqMsRvg8hVA
         7wdVu5iuu/p+hlNgHwAhtgm9TrTyQj7n30/Zb9nGrMX1Lzpst5Ims/JG9+3Tlg2mDcJ+
         eJqw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fasheh.com; s=google; t=1796867997; x=1797472797; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TqR7auisKeyFL1juC7w8TbcFmY3b1WmDTUnGTHeLePU=;
        b=OtsZxLNuRn50KYAaktJ/fx7ptdYOm8mF9LB7ICX75CqNv9EirGETnZCzD6Bv52S0iD
         5o89K0gEwJm5D9r/VT4aBYSv2B4oD/grOriAHqQt0r+Y7zdciS0S5683z8eiBL+1Cm98
         5veK9+ylXTMa8VfbD5U/A5Pft2Mns207YmlhARt0lUkr3nJ8YhhzU7RV+UmNMmqsViej
         STezO0VN+RN7qZIlVrAbSI8OzFeHCQu6kjNkKmlJG3ApTaEgH8DAkxX3MK4VauYiq7Vd
         qb1bikWZEjxbiTWA6JZsWW0iojl4kVfF8So8KeZzBicM8Xq3Utw96PcjiWVZkfalW/KF
         GT0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867997; x=1797472797;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TqR7auisKeyFL1juC7w8TbcFmY3b1WmDTUnGTHeLePU=;
        b=ElRb+cHLUp7XhusuPC4NiD00Cy8yc4KF3Yw/pyBFlriMLbqKp5jH+N7Rw3bTO5fD1l
         lyvKYmjSqrbkaFE6Oyz5U9EhwVqkXndKkWhVz/lz9zItiyDxma2UK5c6yX1GL5fqRl/v
         oR0LsLDW3+lpjtRk/3+KLkEIYU7fjcD6ghm6AXWia92pAQnH5K9aE14bO7Zm84IZ1tPY
         1BkU1gC2Jzl/gp1H0iq0mq7VqeQBUTs7ilD8k7P0cAFGEakldIs15eSdYARzTfOIHdkx
         bt9T5ud2kZRA9rZ+0OTdHRJqcqhDx29r3ISHIkeS9xP5YCSXv/5osWk6yLenmq1jHLNF
         hFhw==
X-Forwarded-Encrypted: i=1; AL+hErGsUZmB31tHlX2Xpl85GviIGK2QMrGFups5IEfHdsLRzg4DdKkzm6WRLAkK7sUeWXSh2QhEh0OK@lists.linux.dev
X-Gm-Message-State: APuU4Z+FQmgguvU7UZe05hzvu6AyP+cAQ8gyIZDVLEd3czMXLPAK00JH
	DI1oI/nlABPtJgxd1eonYxNvVJlc5Zjj9Jkc6i++b06hpxfnjEGyh5xDiCv/eCJulMHC/SQaGmg
	sy1vPaksRErD/HqJ7g7+7ZQgCJXIFq6EWAAXS6MklwpEXPl4WkhHa
X-Gm-Gg: AZFdTZcsCpaQsvMHhATRy1JWUwhfpmWKCqmIJ07+IKH2EbTEiGqeUi0UMKr5qmW+voz
	DlHy6vdXXKqFZDB+MRmpBZWw8ENw8wnufs1I5hdIY5xUheffButLlFW4/hVWQ6sWRWiJBZaMy1z
	VDWVhrYkfNEwkIhWnPtArpf0abmLA+M8IvFYvtU3h0RMQTZdWdf7pzAk9KwW7uUe/4J6CmpYj0D
	sNZ37WEXbddZPt2eQOJygP7vbpWXtaqptawetDgoWzF6sioRQwDz+A9CpkvnSoeSSqX6ERKvNqY
	D2nko+nYqKT2vSowEjbxnL2cyMBS8usuQAOxi4F+7weL6PFebFfBIWiaDNjb2slu9CMCtYPdEYu
	9H7D6UBBx1Qi+cYnmtMnVKpR+EJCZcW60Vo/aG5kW3zwl2gvwfJjbd5SnnwLhBBneMszP
X-Received: by 2002:a05:622a:1b22:b0:55c:abad:a72c with SMTP id
 d75a77b69052e-55e7da42533mr73685131cf.56.1796867996838; Wed, 09 Dec 2026
 17:59:56 -0800 (PST)
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <d2ebd8e8-5110-4c70-a7ce-47b6379d18aa@suse.com> <7ia45wx1c436.fsf@castle.c.googlers.com>
In-Reply-To: <7ia45wx1c436.fsf@castle.c.googlers.com>
From: Mark Fasheh <mark@fasheh.com>
Date: Wed, 9 Dec 2026 17:59:52 -0800
X-Gm-Features: Aa3M54rTzY7DOKrp70GLRyxbnClYg5YfMGwHQ4Qs9MADUCjktOy1obpgSEWFE2Y
Message-ID: <CAGe7X7kA1MCuOVi9gR8eAKscX2UtgnyYvG=FRBA2bTxYGVu2dw@mail.gmail.com>
Subject: Re: could you open a ticket for configuring sashiko
To: Roman Gushchin <roman@kernel.org>
Cc: Heming Zhao <heming.zhao@suse.com>, sashiko@lists.linux.dev, 
	Joseph Qi <joseph.qi@linux.alibaba.com>, roman.gushchin@linux.dev, 
	Joel Becker <jlbec@evilplan.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:33=E2=80=AFPM Roman Gushchin <roman@kernel.org> wr=
ote:
> Is everybody fine with this? Should I merge it?

Fine with me.
  --Mark
