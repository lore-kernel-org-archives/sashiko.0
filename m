Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372067;
	b=cNbnNr0p16JvWLrBXGpbhVk2EvrZoznnTU1kE6iNkyBL3i59gLifFR4aebeNDLRKFfkE
	 gv3B92yPsDd1lbKuKrKkdXdHjjqzWSGt+/TQIfmm3VOPcKHGFvvc/FILBwPJm1d9XHL0B
	 9GlxpOyOqx92ljhuTWF4PSXzCB1bbIi/T4uI739MD7BR03vzBssjhrVCy5PIDZW1Esv+C
	 W17WAyH4jd48o0BzOLfEpYmgu7TznuFKIeSd6MCw8wiZbPsOHz/lpoOQwNrSOM3MAxDrm
	 Kis+EB8vR9meBOCFQ7syiS1tjBTmmeLs/CYYYvY1EcKp2Ac/RFwqEN//nP3YMMKoDqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372067;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Np3d7Q9ZPF0B30OfWxcm+jgTFY3RR0cx2aNZsPbFQn4=;
	b=MHpkxgTiYdjf2HOl8cuZfNMIna0G7mt/Tefa4P6ZvfGRXR4ZHkCZnhpgi65vephd6ctI
	 5tAvDiG7Ut4sT8IXmgTKXKC4OAzSWvtvJDBLepw/jua56LL0zAxATsgXNTA5CN3FevnK8
	 tNXX+CpusvPClRJhlWV8m5QCVUKnjg6S7DU7v7jWSRTNe81xeVOAcsEuVNkoqSjclo/7o
	 GTpaOwcMNQal4FmN11HNXJ9+NpISc/rKtQ+v0vKPEQQ2de5VLAeYRb1mTSwCdK03F6hWU
	 SdFkhsBkBrJNL73EOmh14/u8pmmddEEPlXW00Hq2GjTMtQbXCNcQaK3Exdiy2tnnYHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C583606A322
	for <sashiko@lists.linux.dev>; Fri,  4 Dec 2026 08:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C583606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 267ED68B05; Fri,  4 Dec 2026 09:14:21 +0100 (CET)
Date: Fri, 4 Dec 2026 09:14:20 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>, sashiko@lists.linux.dev,
	hch@lst.de
Subject: Re: request to subscribe linux-nvme
Message-ID: <20261204081420.GA16447@lst.de>
References: <as5G7HWh3TovdMOq@kbusch-mbp> <7ia4h5ip8teq.fsf@castle.c.googlers.com> <as6CeWap_6TyitY4@kbusch-mbp>
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <as6CeWap_6TyitY4@kbusch-mbp>
User-Agent: Mutt/1.5.17 (2007-11-01)

We get a relatively high amount of "does not apply" for nvme.
This seems beause Sashiko doesn't try to apply the patches to the
actual nvme branches (nvme-<ver>, where <ver> is the current
and next merge window, but instead tries the not relevant and
very out of data master branch instead.  So it looks like we'll need
to update the configuration somehow.

On Tue, Oct 13, 2026 at 01:11:53PM -0600, Keith Busch wrote:
> On Tue, Oct 13, 2026 at 04:19:41PM +0000, Roman Gushchin wrote:
> > Keith Busch <kbusch@kernel.org> writes:
> > 
> > > Hi,
> > >
> > > Christoph and I maintain the linux-nvme driver and we would like to
> > > subscribe our mailing list to the sashiko review system. Our mailing
> > > list can be found on lore here:
> > >
> > >   https://lore.kernel.org/linux-nvme/
> > 
> > Sure, added, will roll out later today. Do you want email delivery or
> > just web ui?
> 
> Thanks! Let's start with the email delivery enabled. If it's too much,
> maybe we can change it later, but I'm okay with seeing emails for now.
---end quoted text---
