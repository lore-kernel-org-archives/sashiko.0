Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222807;
	b=Q0/HvQ9gHWnPGcq6E03cnTPJpyNC4z7zwsEqnfYPXqio1Bqz1ISBdCt38X5XluTSONIO
	 tww7gM8LrPmsUBto8H/08RH1HoCCB3h+63PfiJ2gPhZ9h4cpG9UGGT2AjFuhRk1ONdC/D
	 r4kfq8r0AdYT1MVCsqSqz77zQNRTQCwJy7Xc/rVMlZ6r8uuaZQnAl0evLcP5JMhiwvmYg
	 5UlQEQm77NUB4okeK409EdgFRFjb7MtgPdsexzZ/yKRdv4PKArnWBTtnLC0h8SeM7CEwY
	 wTMENz49qnppTxQH8mngGVv2lMTkmrPyIyZzyNBNrvvWud8BXNxh0zw4uHB+XOdxZ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222807;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xDFB+kO/Hg0AoeCN/O88D+PdthWX5+j2/ztNLPU/i6o=;
	b=DEhaOiHkmrr0jdCwSe+IdScq1EGBI7Opd3KP6v9QEo83TUwzm4cIk9t4pigJSIIi0BOQ
	 0skjm8EeRn3Y2OWOMfKbrPcakYBkgVMANetFEv4eSUPlx7iZHOQwKI9LUyUAL9jbyI91d
	 e6NgjbcVHRY49YUya5NemiyjEeFqAHNquEop6+zYorgRo760klbe80URQJLWg2Q/V2ihX
	 gS8Ed3U1DsR/DJ205SSVnqZtAOw7fEOEWfrJgANuLwmf2OIby+Twr19Zjhu1iDju45Kna
	 zXEJQKnjmaw7WQhbFlvhAdjMbBFQhS52/cCHxnhk3vjn+nqF6Dfr0/E5Z30JfnEseyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=OgBikK3f;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6FE606A31A
	for <sashiko@lists.linux.dev>; Wed,  2 Dec 2026 14:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=OgBikK3f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Date:References:In-Reply-To:Subject:Cc:To:From:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=xDFB+kO/Hg0AoeCN/O88D+PdthWX5+j2/ztNLPU/i6o=; b=OgBikK3f8ZhEfMX5dVVGHvyvGh
	c/lTp68UIi4uDZuYPrLb+lXUIvmdzGTPqweWmhioHVUCRnm275XDjw2hojBqDS57BpwKCJseVwWdl
	OvSfOgm7FuToHawC7fU95+24y+SJHot2/+wV4E/L/XMWFtTRMWhjQhU9NILUBL0osfzzWx7IWncxY
	8GZPdoM3CuMxvRK9Qobn5dwgSPNJ5EMFfz8KtKjoJWKS3O1vjnKD1l01ADzFm2aodCoUMRMWligoi
	+2l8nMeHWhHCxjJYnoI49tVSH/MyzEPcCt3vd59qEG50tI7zVQkSySlIKpvchdaqF7skBautWlBoC
	4tKrrdnw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xYlbX-00000001Uat-0qK8;
	Wed, 02 Dec 2026 11:46:43 -0300
Message-ID: <4938508f8c4c862a43b0674a07c44123@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Stefan Metzmacher <metze@samba.org>, Namjae Jeon
 <linkinjeon@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>
Cc: sashiko@lists.linux.dev
Subject: Re: Fwd: [PATCH 0/3] RDMA/cma: reject a pending IB/RoCE connect in
 rdma_disconnect()
In-Reply-To: <90c481a1-9d53-4f2f-937d-c59121942673@samba.org>
References: <sashiko-outbox-245836@kernel.org>
 <90c481a1-9d53-4f2f-937d-c59121942673@samba.org>
Date: Wed, 02 Dec 2026 11:46:42 -0300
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

Hi metze,

Stefan Metzmacher <metze@samba.org> writes:

> I'm wondering if linux-cifs should also have similar setting
> for sashiko like linux-rdma. I find it useful to get the report
> by mail, it also means it's obvious that a vN+1 posting is needed.
> before starting to review.
>
> What do you think?

Yes, I find it very useful, too.

Roman, could you please set up

        linux-cifs@vger.kernel.org

to receive sashiko's review over email?

Thanks.

> -------- Weitergeleitete Nachricht --------
> Betreff: Re: [PATCH 0/3] RDMA/cma: reject a pending IB/RoCE connect in rd=
ma_disconnect()
> Datum: Wed, 02 Dec 2026 13:02:23 +0000
> Von: sashiko-bot@kernel.org
> Antwort an: sashiko-reviews@lists.linux.dev
> An: Stefan Metzmacher <metze@samba.org>
> Kopie (CC): linux-rdma@vger.kernel.org
>
> Sashiko has finished reviewing this 3-patch series:
>
> - Patch 1: no issues found.
> - Patch 2 ("RDMA/cm: add ib_cm_reject_pending_connect()"): 1 potential
>    issue (1 High)
> - Patch 3 ("RDMA/cma: reject a pending IB/RoCE connect in rdma_d..."): 4
>    potential issues (1 High, 2 Medium, 1 Low)
>
> Detailed reviews have been sent as separate replies to patches 2 and 3.
>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796215022.=
git.metze@samba.org
