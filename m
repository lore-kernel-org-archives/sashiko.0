Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395482;
	b=XeEpTOMjjRN50kgOEFtrm/zqZjbdBZHwosYKidLLESn7MkgIdSubLlcfzybSjyPuejbt
	 vJjNoVcMzZFSwWkhCiKZ8TkKGXLlJD2Ew2jdjTN0TMsENJVNpVV6F9GlOxcQcvBW42+qC
	 GOPXRAIgrGO3svfKx3SaRd9hHTlcd26jsgARbJyHxDE8DJnvnqzHpDIKw16OcZ9eSOGkY
	 9vV4M2brIPAQGtQaNY4artITIVN/jm4VxoncI9ND8IU7RixZnyhwJS8vPsscAcnEK3zXG
	 sZ1y+zG8xzrX9WXn5Pestzk06ujnUXRuat0WLMgd5I8PS5HKpuLeN1auayna+DJkZmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395482;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:From:In-Reply-To:Date:Cc:Message-Id:References:
	 To:X-Mailer;
	bh=TY83BA2AOfi1kkagfCliJHuujMvQzw1BK6mkXDPJ2lA=;
	b=GA4FiOdKNQNtlLRb9R1slckRm2D1qqj8wLFhYCMO1+5+5gy5A7dr+D0+MZ7igeIco3Wt
	 N/44FTUu3FkmGLlc28gmH70SlpI1ldgw8F9jylxvUA1kAcC1SxSa0BVUpqncKz3P6PI3c
	 TcEv/lHuk4zVE/kRyuwdQJClphcl5IJ0ea+3l5CvKsL6NRrtvexG3/RGNf/ufJxSqdIYD
	 fsDsdxPLHfvmRqXEafddQbEMN8/D83iWYAKBqNUJmEIwGg/xft1v0McFaDVVzPiRCNhxY
	 VJBYS6fATfWNqxxelpsAneDsxvKwscHZyILyoFuKwn9zJppIPXfS0pvTb5Y4xBPW2Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="A/cTu/P+";
	arc=none smtp.remote-ip=95.215.58.39
Received: from out-39.mta1.migadu.com (out-39.mta1.migadu.com [95.215.58.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B05C606A31A
	for <sashiko@lists.linux.dev>; Sun, 27 Dec 2026 18:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B05C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A/cTu/P+
X-Envelope-To: sashiko@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=wn4jmgnlr+zV1UD7L0kuJsWWQPXkyHW51eGMYwXdPHI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798395479; v=1; x=1799000279;
 b=A/cTu/P+RpaSHhIpKlZs2J/YQRLSslgdPCqY77GMAqChqMI2ODFEpjMJIIoGuJGTzIU9YZ46
 ANIj8CqHvGQ1kMR8ReUqxZiqyQ3a0MRdwLDPOdInGxA7vji41Pvzv6KAR1Q6CdPr+tsz1ffoAeY
 HTJ8zJtlzYMQUI6+seWu+hvI=
X-Envelope-To: sashiko@lists.linux.dev
Received: by mta10.migadu.com with ESMTPS id f8682b77ad0afe72;
	Sun, 27 Dec 2026 18:17:59 +0000
X-Mizu-Trace-ID: f8682b77ad0afe72
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: Add x86@kernel.org to Sashiko tracking
From: Roman Gushchin <roman.gushchin@linux.dev>
In-Reply-To: <20261226210720.GBazAsiFfbE75LiXiT@fat_crate.local>
Date: Sun, 27 Dec 2026 10:17:43 -0800
Cc: sashiko@lists.linux.dev, x86-ML <x86@kernel.org>
Message-Id: <8C06FC0A-CF3D-4FF4-ACC6-E3205653EDF9@linux.dev>
References: <20261226210720.GBazAsiFfbE75LiXiT@fat_crate.local>
To: Borislav Petkov <bp@alien8.de>
X-Mailer: iPad Mail (24B156)

Hi Borislav,

Of course! And yes, all reviews are deduplicated by Message-ID.
It will be enabled soon.

Thanks

> On Dec 26, 2026, at 1:07=E2=80=AFPM, Borislav Petkov <bp@alien8.de> wrote:=

>=20
> =EF=BB=BFHi folks,
>=20
> we tip people do find receiving Sashiko reviews as replies via mail a much=

> useful feature and would like to request that for patches sent to x86@kern=
el.org.
>=20
> However, that mailing alias (yeah, it is not a list) receives a loooot of c=
rap
> so subscribing it would only work, IMO, if you guys track patch review per=

> Message-ID and do not review a patch multiple times. Yeah, I think you do t=
hat
> already and that is all fine but lemme ask to make sure first.
>=20
> In any case, if possible, please send Sashiko review mails of patches sent=
 to
> x86@kernel.org too, pls.
>=20
> Thanks a lot!
>=20
> --
> Regards/Gruss,
>    Boris.
>=20
> https://people.kernel.org/tglx/notes-about-netiquette
