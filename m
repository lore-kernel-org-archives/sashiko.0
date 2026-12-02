Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206959;
	b=gpHRW8g+2iYmral+5yrAD0dFJxqOlxrn1+CcuXRB1Ges2G4W499dW00o/GhNWdRediRA
	 wXJoQ1pessqWkKNWpeCaXzm1lm3oE8W29or8Q09igRHG3fthEJu+1yAMQe3y/gZH7uDXU
	 W6N9x/zLHj0Pn4sg000+O/VuSa0lBIGVUFW+qtTZkguTkaVphFs1Yjzr8qzTXJ7u/l9uq
	 Rm5sw6Au1bLxqJ+YIOsA5mkFtzL8x/SZgXWsfT7aqI5QZsinmq6JCxSvRDBFO1VqzV/jE
	 Ttx9ChzyRI0bvWso+gJPXZBYT1vIsKOIJLodoYLrkLSjYvEcM5s3dZXOHtUOgO8PTpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206959;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=kz4zpgbB2a677DsjrgrvQESC6JI4TW9b4dPiUT6oPFg=;
	b=e4xW984s1vOqTpExBmtF4GAStmqHD753/fhOmDWIC4vHln+VOgIJtelD+JILcgdd+JC+
	 +xzDB8dblS9GRb1kO1mPiTOO46D0bsUSlArWbVIXaFp5dzfIJvQ06RfUaFf6x1JnOuVv0
	 2c+ctQCRVbajVYp1XPLqOjzH8/LQ7goqZ4/mGB92arJkAMVSvZB2IYKguNVI982n8z5qW
	 u1PP34ycilvIiIVGJ2si3BADu83NaCOuj7NFzE7TJAMAhwUMbfwq0U0qJYYNXB+nyZgLP
	 YfxbwtqPuh6tyJYaNCy++1Xx1mcAKf/4SGYvdqX4Ap6+ZpMHXHkgx+lS8dyE1CdcA3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=LLRjEqRu;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 684F5606A31A
	for <sashiko@lists.linux.dev>; Wed,  2 Dec 2026 10:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 684F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=LLRjEqRu
Received: from [192.168.1.70] (unknown [52.172.102.253])
	by linux.microsoft.com (Postfix) with ESMTPSA id 5AEB520B7166;
	Wed,  2 Dec 2026 02:22:31 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 5AEB520B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796206952;
	bh=kz4zpgbB2a677DsjrgrvQESC6JI4TW9b4dPiUT6oPFg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LLRjEqRuXMIi1XG+qd1gDztOBa0dnqSQUDUpJ1vHTx9z9eZKXN7AS7sLITMur8fnQ
	 TZeart4+C8gj4c5CPwa3uZLOK4xojaiN1AyBXGWMBFvlFuye+Zs3vHhkcrC/aDLhBE
	 ADt5mIt04H3V+RkQ9r3yEL+vUZvEhcH7QZW+saRY=
Message-ID: <7c488ab5-529d-4505-8b43-bd516b4fecce@linux.microsoft.com>
Date: Wed, 2 Dec 2026 15:52:29 +0530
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
Subject: Re: Request for Sashiko bug triage/comment access (Hyper-V subsystem)
To: Roman Gushchin <roman@kernel.org>
Cc: sashiko@lists.linux.dev, roman.gushchin@linux.dev
References: <774837f1-6ef0-49fe-9031-852a5a2ff536@linux.microsoft.com>
 <7ia4wlpsv5hz.fsf@castle.c.googlers.com>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <7ia4wlpsv5hz.fsf@castle.c.googlers.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/2/2026 6:54 AM, Roman Gushchin wrote:
> Naman Jain <namjain@linux.microsoft.com> writes:
> 
>> Hi Roman and Sashiko team,
>>
>> I am a Linux kernel developer working on the Hyper-V subsystem, and I
>> have been assigned a bug reported by Sashiko
>> (https://sashiko.dev/#/bug/linux-a5793dcd-bdc2-4b4d-b067-250de398bc53).
>>
>> Could you please authorize my email address
>> (namjain@linux.microsoft.com) so I can log in to sashiko.dev to comment
>> on and triage this bug, as well as future Hyper-V issues reported by
>> Sashiko?
> 
> Hello Naman,
> 
> assigned bugs should work now, but for the rest, please, send an email
> with corresponding maintainers in cc or please ask them to send a
> corresponding PR. I rely on maintainers to decide who they want to
> delegate.

Acked.

Thanks,
Naman
