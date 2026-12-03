Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314251;
	b=Grufr13F6lITogNRlSVPjZbo3T4tjH8xWZQZJvp3N1h8u7SmHwBpInVCjRojQ4c8QkYb
	 JFmddLGPZqrBraWi7As6iqR3U/uHYM21uICNfnTdQL5nT0kZltDFUMku+3c+O9Dp+3dbe
	 2syLP+H9awx9eb1WkHM7IjsWquo6Yo9DQPJk7xBRqHlqb6yg0steQGSRk4PY6kbOXAiCQ
	 Boa9ss8TOq26SYo0Tlz8rqMuwHXPEup9Nv5idYGpz2yAMo1NUTQmqdUQNTQKLJbHCLex1
	 zoKlPOp48EX8I4RrGMpmSvdMl2ekiP8Us+WLeNYJ9/cc0wAIHI1+vREQzA00nWyTAgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Content-Language:To:Subject:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LKuaqS6uTrL656/IefSOlowenL2rHhyKb2qN5HSeDXg=;
	b=sqTnr9vIgIzWArX5I+NPRqV3O0NwEH7im828vrzRmlvQJucE3Goh9A15vsQjd2GKV5H+
	 BUXwCYNs0sVAzFfH/EZ4495MgG/Mna1LAs4hECKER9x1oJ4dp0TaDo8fq9IDEbf9S/TX6
	 329vRZG3Bl268fof1+C0Af67vH33EIsdFw5kl8BbogMH5G3eNBCnPLYyydW1xbkLFgWw/
	 h2Z9YukkpfaqiIaxv4pKJUgnCrBDEdXeZoymbC3ZQihXE0SjQQMDwVbK+6I5CiBcA2c02
	 h4Ss1sUZP8nbA6+W6T29K36xs2QxWPDD9fzkxV0S/OwfroitTUHopAgreTew2i62MVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gobvAxx4;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0C3606A322
	for <sashiko@lists.linux.dev>; Thu,  3 Dec 2026 16:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E0C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gobvAxx4
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c499b5be0f1so674466b.0
        for <sashiko@lists.linux.dev>; Thu, 03 Dec 2026 08:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796314249; x=1796919049; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:subject:to
         :content-language:from:user-agent:mime-version:date:message-id:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LKuaqS6uTrL656/IefSOlowenL2rHhyKb2qN5HSeDXg=;
        b=gobvAxx44COeNvCelsMOegVssDSxiAuIvB7ZmBw/6LyKabmQVq5YJcmWi/wD3GeyXP
         tjd6XfeBt/ErEWr0US6t+s+3PFahgntIKGkqQpmRb4CcgsxCwIVQaqv+9ze/cbKGIH42
         iMRdc/xUk0TFCSJnplkFHdRlhsMyKa4ieHy30jBUB82Jh/WRr7uUQtsK67a3MbaeXeO/
         zOm7gY3wUv4etxfYDO1Dwn5Ld8JRPD/aZuYuIdWeVEjitSpPEOWDPYzelYJh7kZYeEJp
         N5AfIFW7ekvmCi9IsU5BkM+ydIlg0cjXsXhJY8zeycXztxrTAcIQInQui/5Lq/oPsTAW
         ySnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314249; x=1796919049;
        h=content-transfer-encoding:content-type:cc:subject:to
         :content-language:from:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LKuaqS6uTrL656/IefSOlowenL2rHhyKb2qN5HSeDXg=;
        b=nsue/JXKjOJL0XMTQvFHhyCAsSRVW1OGhjEHndto9KLL4M+HqFhWdqQYrdgkem/Pix
         8WAMH1bzTHccEOJmYZOIuGjXbNyb+CyJXUY6hulTakw+C/+YIhsGJUOtyDLMXuCoCtMw
         BGNVIPudphgnpPBa9rbQ8X7ldNXj+JtvvywzxwfynFydpliECSU9aEm9iJp6JmGTmrZJ
         gQvC2iAowUHNQNj9v6OLOUotZbBjbh4PI+QUm4ftvuHNeCmXaJU0P/Wmgqd+jUGLcVOe
         /yI2dQvPLt+I5hAoERosdkdD8Evm63bvwettcac6A9w7YZYvOnLzsHxNn020rCMBi6AV
         Sm3g==
X-Gm-Message-State: APuU4Z/vjo4COYnEyMmGeKwMgpyCma7+h1aJg5UwFbXacnCmhLEUjo8M
	/RcZp8spI6QV4ZL8/87fJhodlhA7J972NULHWEUgcPaQSWHrKvO0XriBsCW9ih+uRcUJE1V37R+
	4l2HiN30=
X-Gm-Gg: AZFdTZddjO0U9am+XhgReNACzzzg2ME8NYKxKuIkPURd/cLZSgqQgqL13is5JAiIki+
	G1QYlLvNl16/cgH2Rfq5mvCPpR/bcPTtrKiqiwN+KBR6GEwofkYMs3rZOBokBMQwMi4EgR8DEpt
	VtUkiSxg9UiOH5t+NQGkXL/36YEABSYqCOvkeaFtSeZ6f99CEL7b+/DWR9JkGDKxBO7XWrpmUdE
	tSNAZeR8yzq4c0ME/+2iu4sfasihxCyvmo1M6TamDWZHAdvwfvEeYbfIZTCxxhdIkhR8uWIzcOb
	u38vo2xnP/QZQ6CExkMViHpPngY0VrXJ2oAGP8GdND86PUTiNzsPoBipdh1oUOYOuMS1gUvyDqd
	AUqn0UJQI9QyK0Jgzec/+e9luGgXnJMZWCQ6sniiSMxXEUGwlfXdHu3aGCnvaOsyyNsFLYVJlTE
	JYsMH3QCK9+cLLXyn60N0S1S/VxY7uEaTwqXFaK0XJ+hvpBwGMT5Bz+a/47JtSm+V3senaTHvb7
	JlXfxHQQd8IEJtobx+VznPGRMda6NTuUaPiRY4lTn3m8gXeKL8P+GM178KsPHVUkymP2m7csmEw
	+hcQPc75I0PLWil9WhvCuTVVIb3BMECc+g==
X-Received: by 2002:a17:906:5a92:b0:c51:3b84:6fb8 with SMTP id a640c23a62f3a-c524ac692a6mr193727866b.4.1796314249034;
        Thu, 03 Dec 2026 08:10:49 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm4982710a91.12.2026.12.03.08.10.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:10:48 -0800 (PST)
Message-ID: <d2ebd8e8-5110-4c70-a7ce-47b6379d18aa@suse.com>
Date: Fri, 4 Dec 2026 00:10:43 +0800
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
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
To: sashiko@lists.linux.dev, Joseph Qi <joseph.qi@linux.alibaba.com>,
 roman.gushchin@linux.dev
Subject: could you open a ticket for configuring sashiko
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 roman@kernel.org
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Roman,

I created a PR to enable Sashiko review results for the ocfs2-devel mailing list
and the recipients.

PS: Joseph, Mark and Joel are the ocfs2 maintainers.

PR: https://github.com/sashiko-dev/sashiko/pull/990

Thanks,
Heming
