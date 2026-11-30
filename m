Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012500;
	b=uAWnVgZbIbTzMqW2TOsnxqrAU/en7n5r+qDGTWDOVz9JQTADLmyJUbdFV4D40GYunk6l
	 37xVVZ1p++QWLxRiKiMZWfDuSvVuDE69jgZOcUFniIOU/D0J/LVCAsWZxYdXL3xOax9eG
	 HKoGY9EcvdaR/A6uLLR5XlIs/JI087jpgscWhF8wWsZeMc8Q1boZWr/A1YAadAD3jJMkq
	 vtas0LjsDsIf7KpzqATkKXV2CEsMVbv4GdlmkPpPaomHU0aIyOup42PVd0rW1wXBeLIFP
	 T5pWyOcAV8EgH7WfrSRhsuBNBphD4fG0g2AEAUnSylrqwxrJopGV9W5RVEpa2SfLLcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012500;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=1TiR7gsLaUM/IRub2fVcU1PhBEcUFE1HefnlPBQQsSw=;
	b=TZOd1TU8AD1qMT0PPW/49MxbZS6f0W7ZCst6SrgHGi3mzErVTkX8FdCh1AlNCkClO13H
	 WIIcwnRWgirdqkOwR15esff0xHqIzrNZZHcBa4rxqt2Biyx6AEcF7jDAW2bPrBmtLdUhJ
	 tA7n4cH7QeFV2FhDjAqt5/XlJx9O4iQMUszdGFH0ub4EVObAgN56styIM/MzznpvBv/mn
	 ybE6zn1a4NGVNhZTgOffm26mYcCu1Vn9xJgrG3WuR0OeYFjqg03ZjttyFB8eUNa/zZiAn
	 B3yO+JhjyCUp+UCBuE161J5AOrETjzjMzvHS7kcOQUVSVUgcM4rsSRLcYyToPh6mKqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=e1uSdiXV;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43423606A31C
	for <sashiko@lists.linux.dev>; Mon, 30 Nov 2026 04:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43423606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=e1uSdiXV
Received: from [10.95.64.116] (unknown [52.172.102.253])
	by linux.microsoft.com (Postfix) with ESMTPSA id 1E08820B7166;
	Sun, 29 Nov 2026 20:21:25 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 1E08820B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796012486;
	bh=1TiR7gsLaUM/IRub2fVcU1PhBEcUFE1HefnlPBQQsSw=;
	h=Date:To:From:Subject:From;
	b=e1uSdiXVpS87WKFKHzJXPoOHweZZLzdfJZ5sLLs5tgdXBkUfBgC5RLhQpfrHmNsfh
	 hIyjiTlQIcqydIb35QCnTNnhzUi+G12DRCKatogNGN3m3AWuR6hUUMevzhc3ADe7Q3
	 ZWD898eFjhNQ2JMFUOrAwhdrXAD/sYCh2k3du8F8=
Message-ID: <774837f1-6ef0-49fe-9031-852a5a2ff536@linux.microsoft.com>
Date: Mon, 30 Nov 2026 09:51:29 +0530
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
Content-Language: en-US
To: sashiko@lists.linux.dev, roman.gushchin@linux.dev
From: Naman Jain <namjain@linux.microsoft.com>
Subject: Request for Sashiko bug triage/comment access (Hyper-V subsystem)
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Roman and Sashiko team,

I am a Linux kernel developer working on the Hyper-V subsystem, and I
have been assigned a bug reported by Sashiko
(https://sashiko.dev/#/bug/linux-a5793dcd-bdc2-4b4d-b067-250de398bc53).

Could you please authorize my email address
(namjain@linux.microsoft.com) so I can log in to sashiko.dev to comment
on and triage this bug, as well as future Hyper-V issues reported by
Sashiko?

Thanks,
Naman
